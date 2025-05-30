From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/74] px4-uorb-headers: fix build
Date: Fri, 30 May 2025 07:00:12 +0000
Message-ID: <412266.patch.aff1d8638072@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/aff1d8638072e22dbe161afec62469fbe9614b44
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Micro-XRCE-DDS-Client moved from PX4's fork to eProsima's real upstream
  (3.0.2) in an earlier commit; bump the find_package() version requirement
  to match instead of leaving it pointed at the old fork's 2.4.0.
- Pin empy to 3.3.4: PX4's own msg generator uses the module-level
  em.RAW_OPT/em.BUFFERED_OPT API that empy 4.0 removed, and PX4's own
  requirements.txt already constrains "empy>=3.3,<4" for exactly this
  reason. pyros-genmsg is built against the same pinned empy so only one
  em.py ends up on PYTHONPATH.
- Add pyros-genmsg: PX4's uORB header generator imports genmsg to parse
  .msg files, previously missing entirely.
- cmakeConfigurePhase (from the cmake setup hook) cd's into the build
  directory and never cd's back out, so the custom buildPhase/installPhase
  below were operating on the wrong paths; fix them to match.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../find-package-microxrcedds-client.patch    |  2 +-
 pkgs/by-name/px/px4-uorb-headers/package.nix  | 30 +++++++++++++++----
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
index 332192fba0de..3355d267476e 100644
--- a/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
@@ -13,7 +13,7 @@
 +	# micro-xrce-dds-client/package.nix in nixpkgs). microxrcedds_clientConfig
 +	# transitively requires microcdr itself, so no separate find_package()
 +	# call for it is needed here.
-+	find_package(microxrcedds_client 2.4.0 REQUIRED)
++	find_package(microxrcedds_client 3.0.2 REQUIRED)
  
 -	px4_add_git_submodule(TARGET git_micro_xrce_dds_client PATH "${microxrceddsclient_src_dir}")
 -
diff --git a/pkgs/by-name/px/px4-uorb-headers/package.nix b/pkgs/by-name/px/px4-uorb-headers/package.nix
index 5136fdd32f96..a1dd83a7f9de 100644
--- a/pkgs/by-name/px/px4-uorb-headers/package.nix
+++ b/pkgs/by-name/px/px4-uorb-headers/package.nix
@@ -2,15 +2,32 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchPypi,
 
   cmake,
-  empy ? python3Packages.empy,
+  # PX4-Autopilot's own Tools/setup/requirements.txt pins "empy>=3.3,<4":
+  # empy 4.0 removed the module-level em.RAW_OPT/em.BUFFERED_OPT API that
+  # PX4's msg generator actually uses, in favor of a new Interpreter-based
+  # API, so this is a real upstream constraint rather than a stale one to
+  # bump past - use the last 3.x release instead of the (incompatible)
+  # python3Packages.empy default.
+  empy ? python3Packages.empy.overridePythonAttrs (old: rec {
+    version = "3.3.4";
+    src = fetchPypi {
+      pname = "empy";
+      inherit version;
+      hash = "sha256-c6xJeFtgFHnfTqGKfHm8EwSop8NMArlHLPEgauiPAbM=";
+    };
+  }),
   heatshrink,
   jinja2 ? python3Packages.jinja2,
   kconfiglib ? python3Packages.kconfiglib,
   micro-xrce-dds-client,
   ninja,
   px4-gpsdrivers,
+  # Built against the same pinned empy as above, so only one em.py ends up
+  # on PYTHONPATH.
+  pyros-genmsg ? python3Packages.pyros-genmsg.override { inherit empy; },
   rsync,
   symforce ? python3Packages.symforce,
 
@@ -87,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     jinja2
     kconfiglib
     ninja
+    pyros-genmsg
     symforce
   ];
 
@@ -94,11 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "PX4_CONFIG" "px4_sitl_default")
   ];
 
+  # cmakeConfigurePhase (from the cmake setup hook) cd's into $cmakeBuildDir
+  # ("build") and never cd's back out, so build/installPhase both continue
+  # to run from inside build/ rather than the source root.
   buildPhase = ''
     runHook preBuild
 
-    cmake -Bbuild -S. $CMAKE_FLAGS
-    cmake --build build --target uorb_headers
+    cmake --build . --target uorb_headers
 
     runHook postBuild
   '';
@@ -107,10 +127,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/include/uORB/topics
-    cp -rv build/generated/uORB/topics/* $out/include/uORB/topics/
+    cp -rv uORB/topics/* $out/include/uORB/topics/
 
     mkdir -p $out/share/px4-uorb/msg
-    cp -rv msg/* $out/share/px4-uorb/msg/
+    cp -rv ../msg/* $out/share/px4-uorb/msg/
 
     runHook postInstall
   '';
