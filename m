From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.extra-cmake-modules: fix strictDeps usage
Date: Sat, 25 Jan 2025 23:48:05 +0000
Message-ID: <376831.patch.b7f046b9d415@nixpkgs.nixlore.dev>
In-Reply-To: <376831@nixpkgs.nixlore.dev>
References: <376831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376831/commits/b7f046b9d4152003661bba9202cca77b9f4f66a4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-frameworks/extra-cmake-modules/default.nix   | 12 ++++++++++++
 .../kde-frameworks/extra-cmake-modules/setup-hook.sh |  6 ++++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
index 11a807d190ad..c3aa3f518e22 100644
--- a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
@@ -2,6 +2,7 @@
   mkDerivation,
   lib,
   fetchpatch,
+  bash,
   cmake,
   pkg-config,
 }:
@@ -19,11 +20,22 @@ mkDerivation {
 
   outputs = [ "out" ]; # this package has no runtime components
 
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    bash
+  ];
+
+  # note: these will be propagated into the same list extra-cmake-modules is in
   propagatedBuildInputs = [
     cmake
     pkg-config
   ];
 
+  strictDeps = true;
+
   setupHook = ./setup-hook.sh;
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
index abf330fd9662..853a163fab98 100644
--- a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh
@@ -1,3 +1,9 @@
+ecmCMakeFlags() {
+    appendToVar cmakeFlags "-DECM_DIR=@out@/share/ECM/cmake"
+}
+
+preConfigureHooks+=(ecmCMakeFlags)
+
 ecmEnvHook() {
     addToSearchPath XDG_DATA_DIRS "$1/share"
     addToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
