From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgbm: 24.3.4 -> 25.0.1, add small patch for The Future
Date: Thu, 06 Mar 2025 09:07:19 +0000
Message-ID: <387540.patch.7439d1c3ba4d@nixpkgs.nixlore.dev>
In-Reply-To: <387540@nixpkgs.nixlore.dev>
References: <387540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387540/commits/7439d1c3ba4d18939029300c42bee2c576107d52
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/gbm-header.patch | 13 +++++++++++++
 pkgs/development/libraries/mesa/gbm.nix          | 11 +++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/mesa/gbm-header.patch

diff --git a/pkgs/development/libraries/mesa/gbm-header.patch b/pkgs/development/libraries/mesa/gbm-header.patch
new file mode 100644
index 000000000000..e7811db3e4fb
--- /dev/null
+++ b/pkgs/development/libraries/mesa/gbm-header.patch
@@ -0,0 +1,13 @@
+diff --git a/src/gbm/meson.build b/src/gbm/meson.build
+index eaed028d049..1a826c8792d 100644
+--- a/src/gbm/meson.build
++++ b/src/gbm/meson.build
+@@ -43,7 +43,7 @@ if with_tests
+   test('gbm-abi-check', abi_check, suite : ['gbm'])
+ endif
+ 
+-install_headers('main/gbm.h')
++install_headers('main/gbm.h', 'main/gbm_backend_abi.h')
+ 
+ pkg.generate(
+   name : 'gbm',
diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
index 42d8f1b48b64..92b26b2a74da 100644
--- a/pkgs/development/libraries/mesa/gbm.nix
+++ b/pkgs/development/libraries/mesa/gbm.nix
@@ -20,16 +20,23 @@ stdenv.mkDerivation rec {
 
   # We don't use the versions from common.nix, because libgbm is a world rebuild,
   # so the updates need to happen separately on staging.
-  version = "24.3.4";
+  version = "25.0.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-1RUHbTgcCxdDrWjqB0EG4Ny/nwdjQHHpyPauiW/yogU=";
+    hash = "sha256-9D4d7EEdZysvXDRcmpbyt85Lo64sldNRomp6/HUVORo=";
   };
 
+  # Install gbm_backend_abi.h header - this is to simplify future iteration
+  # on building Mesa and friends with system libgbm.
+  # See also:
+  # - https://github.com/NixOS/nixpkgs/pull/387292
+  # - https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/33890
+  patches = [ ./gbm-header.patch ];
+
   mesonAutoFeatures = "disabled";
 
   mesonFlags = [
