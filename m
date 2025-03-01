From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigil: 2.0.1 -> 2.4.2
Date: Sat, 01 Mar 2025 00:32:02 +0000
Message-ID: <385949.patch.6db3a857b542@nixpkgs.nixlore.dev>
In-Reply-To: <385949@nixpkgs.nixlore.dev>
References: <385949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385949/commits/6db3a857b542615f324cb969d3109f6377fa3d2d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sigil/default.nix | 20 ++++++++++----------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
index 4bba56f46e32..5a398a4af5dd 100644
--- a/pkgs/applications/editors/sigil/default.nix
+++ b/pkgs/applications/editors/sigil/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -10,19 +10,19 @@
   qtbase,
   qttools,
   qtwebengine,
-  qtxmlpatterns,
+  qtsvg,
   python3Packages,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "sigil";
-  version = "2.0.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     repo = "Sigil";
     owner = "Sigil-Ebook";
-    rev = version;
-    sha256 = "sha256-d54N6Kb+xLMxlRwqxqWXnFGQCvUmSy9z6j86aV+VioU=";
+    tag = version;
+    hash = "sha256-/lnSNamLkPLG8tn0w8F0zFyypMUXyMhgxA2WyQFegKw=";
   };
 
   pythonPath = with python3Packages; [ lxml ];
@@ -39,7 +39,7 @@ mkDerivation rec {
     qtbase
     qttools
     qtwebengine
-    qtxmlpatterns
+    qtsvg
     python3Packages.lxml
   ];
 
@@ -55,12 +55,12 @@ mkDerivation rec {
        ''${qtWrapperArgs[@]}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Free, open source, multi-platform ebook (ePub) editor";
     homepage = "https://github.com/Sigil-Ebook/Sigil/";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
     # currently unmaintained
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "sigil";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55b055137e82..1ea6d0fbb3cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4924,7 +4924,7 @@ with pkgs;
 
   shiv = with python3Packages; toPythonApplication shiv;
 
-  sigil = libsForQt5.callPackage ../applications/editors/sigil { };
+  sigil = qt6.callPackage ../applications/editors/sigil { };
 
   slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
 
