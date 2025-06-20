From: "sapphire-arches" <srkoser+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cynthion: build FPGA bitstreams
Date: Fri, 20 Jun 2025 01:47:21 +0000
Message-ID: <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
In-Reply-To: <418303@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303/commits/a66b7e87800227f2346a0b3a7a277d4bd5a68d6c
X-GitHub-Login: sapphire-arches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are required for `cynthion flash` and `cynthion update` to work.

Some platforms are disabled due to the following upstream bugs:
- https://github.com/greatscottgadgets/cynthion/issues/252
- https://github.com/greatscottgadgets/cynthion/issues/253
---
 .../python-modules/cynthion/build-gateware.sh | 12 +++
 .../python-modules/cynthion/build_gateware.py | 91 +++++++++++++++++++
 .../python-modules/cynthion/default.nix       | 30 +++++-
 3 files changed, 132 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/development/python-modules/cynthion/build-gateware.sh
 create mode 100644 pkgs/development/python-modules/cynthion/build_gateware.py

diff --git a/pkgs/development/python-modules/cynthion/build-gateware.sh b/pkgs/development/python-modules/cynthion/build-gateware.sh
new file mode 100755
index 000000000000..f6ad389fc395
--- /dev/null
+++ b/pkgs/development/python-modules/cynthion/build-gateware.sh
@@ -0,0 +1,12 @@
+echo "Sourcing build-gateware-hook"
+
+_buildGatewareHook() (
+    echo "Building gateware"
+    # find site-packages
+    echo "site_packages" "$out/@pythonSitePackages@"
+
+    BUILD_GATEWARE_MAX_WORKERS=${enableParallelBuilding:+${NIX_BUILD_CORES}} \
+      python @buildGatewareScript@ "$out/@pythonSitePackages@/cynthion/assets"
+)
+
+postInstallHooks+=(_buildGatewareHook)
diff --git a/pkgs/development/python-modules/cynthion/build_gateware.py b/pkgs/development/python-modules/cynthion/build_gateware.py
new file mode 100644
index 000000000000..509b3cd74742
--- /dev/null
+++ b/pkgs/development/python-modules/cynthion/build_gateware.py
@@ -0,0 +1,91 @@
+#!/usr/bin/env python3
+
+import asyncio
+import cynthion.gateware.platform
+import inspect
+import logging
+import os
+from pathlib import Path
+import sys
+
+logging.basicConfig(level=logging.INFO, format="%(asctime)s:%(name)32s:%(message)s")
+
+logger = logging.getLogger("build-gateware")
+
+async def build_bitstream(semaphore: asyncio.Semaphore, assets_dir: Path, platform: str, bistream: str) -> str:
+    async with semaphore:
+        logger = logging.getLogger(f"build-gateware.{platform}.{bistream}")
+        logger.info(f"build started")
+
+        env = os.environ.copy()
+        env["LUNA_PLATFORM"] = f"cynthion.gateware.platform:{platform}"
+
+        out_dir = assets_dir / platform
+        out_path = out_dir / f"{bistream}.bit"
+        out_dir.mkdir(parents=True, exist_ok=True)
+
+        process = await asyncio.create_subprocess_exec(
+            "python",
+            "-m",
+            f"cynthion.gateware.{bistream}.top",
+            "--output",
+            str(out_path),
+            env=env,
+            stdout=asyncio.subprocess.PIPE,
+            stderr=asyncio.subprocess.PIPE,
+        )
+
+        stdout, stderr = await process.communicate()
+        try:
+            logger.info(stdout.decode('utf-8'))
+            logger.info(stderr.decode('utf-8'))
+        except UnicodeDecodeError:
+            logger.info(stdout)
+            logger.info(stderr)
+
+        if process.returncode != 0:
+            logger.error(f"build failed with exit code {process.returncode}")
+            raise ValueError(f"Process return code {process.returncode}")
+            sys.exit(1)
+        logger.info("build complete")
+
+async def main():
+    assets_dir = Path(sys.argv[1])
+    max_workers = int(os.getenv("BUILD_GATEWARE_MAX_WORKERS")) or 1
+    luna_platforms = set()
+    bitstreams = ["analyzer", "facedancer", "selftest"]
+
+    # collect the platforms we need to build
+    for name, obj in inspect.getmembers(cynthion.gateware.platform):
+        if inspect.isclass(obj):
+            luna_platforms.add(name)
+
+    print(luna_platforms)
+    # remove known-broken platforms
+    # Fails to meet timing
+    # https://github.com/greatscottgadgets/cynthion/issues/253
+    luna_platforms.remove("CynthionPlatformRev0D3")
+    # dm_chrip resource not defined for these platforms
+    # https://github.com/greatscottgadgets/cynthion/issues/252
+    luna_platforms.remove("CynthionPlatformRev0D6")
+    luna_platforms.remove("CynthionPlatformRev0D7")
+    luna_platforms.remove("CynthionPlatformRev1D0")
+    luna_platforms.remove("CynthionPlatformRev1D1")
+    luna_platforms.remove("CynthionPlatformRev1D2")
+    luna_platforms.remove("CynthionPlatformRev1D3")
+
+    logger.info(f"Building gateware with {max_workers} workers")
+    semaphore = asyncio.Semaphore(max_workers)
+
+    results = await asyncio.gather(*[
+        build_bitstream(semaphore, assets_dir, platform, bitstream)
+        for platform in luna_platforms for bitstream in bitstreams
+    ], return_exceptions=True)
+
+    for result in results:
+        if result is not None:
+            logger.error(result)
+            return 1
+    return 0
+
+sys.exit(asyncio.run(main()))
diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index ebaaea6079cf..3efe9a032347 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -2,6 +2,14 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  python,
+
+  # gateware
+  makeSetupHook,
+  nextpnr,
+  trellis,
+  which,
+  yosys,
 
   # build-system
   setuptools,
@@ -25,6 +33,21 @@
   pytestCheckHook,
   udevCheckHook,
 }:
+let
+  buildGatewareHook = makeSetupHook {
+    name = "build-gateware-hook";
+    substitutions = {
+      pythonSitePackages = python.sitePackages;
+      buildGatewareScript = ./build_gateware.py;
+    };
+    propagatedBuildInputs = [
+      nextpnr
+      trellis
+      which
+      yosys
+    ];
+  } ./build-gateware.sh;
+in
 buildPythonPackage rec {
   pname = "cynthion";
   version = "0.2.4";
@@ -45,7 +68,10 @@ buildPythonPackage rec {
       --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
-  nativeBuildInputs = [ udevCheckHook ];
+  nativeBuildInputs = [
+    udevCheckHook
+    buildGatewareHook
+  ];
 
   build-system = [
     setuptools
@@ -73,6 +99,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  enableParallelBuilding = true;
+
   pythonImportsCheck = [ "cynthion" ];
 
   # Make udev rules available for NixOS option services.udev.packages
