From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ayatana-indicator-keyboard: 24.7.0 -> 24.7.0-unstable-2024-11-09, apply patch to fix segfault loop in greeter
Date: Tue, 16 Apr 2024 19:41:35 +0000
Message-ID: <304614.patch.d123a3675c6c@nixpkgs.nixlore.dev>
In-Reply-To: <304614@nixpkgs.nixlore.dev>
References: <304614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304614/commits/d123a3675c6c2cb4be332f77c4772e21221e6aef
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ay/ayatana-indicator-keyboard/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix b/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix
index 557afcecdb68..06c358c2bc79 100644
--- a/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-keyboard/package.nix
@@ -2,7 +2,8 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  fetchpatch,
+  unstableGitUpdater,
   nixosTests,
   accountsservice,
   cmake,
@@ -20,15 +21,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ayatana-indicator-keyboard";
-  version = "24.7.0";
+  version = "24.7.0-unstable-2024-11-09";
 
   src = fetchFromGitHub {
     owner = "AyatanaIndicators";
     repo = "ayatana-indicator-keyboard";
-    rev = finalAttrs.version;
-    hash = "sha256-W7AvSU2k1vCz6drnm7MDTUNC1irljXjgnFsprYxKAg0=";
+    rev = "270798fbb77775a01fa339622a16c365acb57d67";
+    hash = "sha256-3mjOvjtF9a3NK/IawWGwqiw/dkRkW6MISMDyoSlYylc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "0001-ayatana-indicator-keyboard-Never-crash-when-getting-system-layouts.patch";
+      url = "https://github.com/AyatanaIndicators/ayatana-indicator-keyboard/commit/f4aba7e7e809b6c72971142a63aac233df5e1391.patch";
+      hash = "sha256-ypiIn8vpxWjOqt6RoUnyW4LR2R0fsfP+qip991iSSu8=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace data/CMakeLists.txt \
       --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})' \
@@ -75,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
+    updateScript = unstableGitUpdater { };
   };
 
   meta = {
