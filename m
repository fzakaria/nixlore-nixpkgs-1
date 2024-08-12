From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffado: support cross compilation
Date: Mon, 12 Aug 2024 09:53:03 +0000
Message-ID: <334096.patch.5793126b31c3@nixpkgs.nixlore.dev>
In-Reply-To: <334096@nixpkgs.nixlore.dev>
References: <334096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334096/commits/5793126b31c3cbffb42c1aff1082e4e682848fc3
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ffado/default.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 2196a5730aa2..a73f8209cf2e 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -49,13 +49,25 @@ stdenv.mkDerivation rec {
   prePatch = ''
     substituteInPlace ./support/tools/ffado-diag.in \
       --replace /lib/modules/ "/run/booted-system/kernel-modules/lib/modules/"
+
+    # prevent build tools from leaking into closure
+    substituteInPlace support/tools/SConscript --replace-fail \
+      'support/tools/ffado-diag --static' \
+      "echo '"'See `nix-store --query --tree ${placeholder "out"}`.'"'"
+  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # skip the CC sanity check, since that requires invoking cross-compiled binaries during build
+    substituteInPlace SConstruct \
+      --replace-fail 'conf.CompilerCheck()' 'True' \
+      --replace-fail "pkg-config" "$PKG_CONFIG"
+    substituteInPlace admin/pkgconfig.py \
+      --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
   nativeBuildInputs =
     [
       (scons.override {
         # SConstruct script depends on distutils removed in Python 3.12
-        python3Packages = python311.pkgs;
+        python3Packages = python311.pythonOnBuildForHost.pkgs;
       })
       pkg-config
       which
@@ -68,6 +80,8 @@ stdenv.mkDerivation rec {
 
   prefixKey = "PREFIX=";
   sconsFlags = [
+    "CUSTOM_ENV=True"  # tell SConstruct to use nixpkgs' CC/CXX/CFLAGS
+    "DETECT_USERSPACE_ENV=False"
     "DEBUG=False"
     "ENABLE_ALL=True"
     "BUILD_TESTS=True"
@@ -97,11 +111,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
   dontWrapQtApps = true;
-
-  postInstall = ''
-    # prevent build tools from leaking into closure
-    echo 'See `nix-store --query --tree ${placeholder "out"}`.' > $out/lib/libffado/static_info.txt
-  '';
+  strictDeps = true;
 
   preFixup = lib.optionalString withMixer ''
     wrapQtApp "$bin/bin/ffado-mixer"
