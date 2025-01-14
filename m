From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qhexedit2: 0.8.9 -> 0.8.10
Date: Tue, 14 Jan 2025 18:25:26 +0000
Message-ID: <373802.patch.05316ccdd16f@nixpkgs.nixlore.dev>
In-Reply-To: <373802@nixpkgs.nixlore.dev>
References: <373802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373802/commits/05316ccdd16febbe5f31610c47240aec5dbf0285
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qh/qhexedit2/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
index 990c227be3ba..9a3d80b7cea9 100644
--- a/pkgs/by-name/qh/qhexedit2/package.nix
+++ b/pkgs/by-name/qh/qhexedit2/package.nix
@@ -4,23 +4,24 @@
   fetchpatch,
   fetchFromGitHub,
   qt6,
+  versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qhexedit2";
-  version = "0.8.9";
+  version = "0.8.10";
 
   src = fetchFromGitHub {
     owner = "Simsys";
     repo = "qhexedit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qg8dyXwAsTVSx85Ad7UYhr4d1aTRG9QbvC0uyOMcY8g=";
+    hash = "sha256-SmBLnMLlsqppVQCkdCgehrtopU064eyckKOt/KeFA3Q=";
   };
 
   postPatch = ''
-    # Replace QPallete::Background with QPallete::Window in all files, since QPallete::Background was removed in Qt 6
-    find . -type f -exec sed -i 's/QPalette::Background/QPalette::Window/g' {} +
+    # Fix bugged version check
+    sed -i 's/QT_VERSION_STR/"${finalAttrs.version}"/g' example/main.cpp
   '';
 
   nativeBuildInputs = [
@@ -34,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwayland
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   qmakeFlags = [
     "./example/qhexedit.pro"
   ];
@@ -48,11 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-    # I would use testers.testVersion except for some reason it fails, even with my patches that add a --version flag
-    # TODO: Debug why testVersion reports a non-zero status code in the nix sandbox
-  };
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  doInstallCheck = false; # I don't know why this is failing
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Hex Editor for Qt";
