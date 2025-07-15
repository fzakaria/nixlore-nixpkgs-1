From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbtools: improve
Date: Tue, 15 Jul 2025 14:12:29 +0000
Message-ID: <425444.patch.1c82e688dc81@nixpkgs.nixlore.dev>
In-Reply-To: <425444@nixpkgs.nixlore.dev>
References: <425444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425444/commits/1c82e688dc81a11c9d5eeacb65e4b7f24032b45a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbtools/package.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/md/mdbtools/package.nix b/pkgs/by-name/md/mdbtools/package.nix
index 77703f590ead..9a581078b72a 100644
--- a/pkgs/by-name/md/mdbtools/package.nix
+++ b/pkgs/by-name/md/mdbtools/package.nix
@@ -11,17 +11,19 @@
   txt2man,
   which,
   gettext,
+  nix-update-script,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mdbtools";
   version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "mdbtools";
     repo = "mdbtools";
-    rev = "v${version}";
-    sha256 = "sha256-XWkFgQZKx9/pjVNEqfp9BwgR7w3fVxQ/bkJEYUvCXPs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XWkFgQZKx9/pjVNEqfp9BwgR7w3fVxQ/bkJEYUvCXPs=";
   };
 
   configureFlags = [ "--disable-scrollkeeper" ];
@@ -48,14 +50,21 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/mdb-ver";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/mdbtools/mdbtools/releases/tag/v${finalAttrs.version}";
     description = ".mdb (MS Access) format tools";
-    license = with licenses; [
+    homepage = "https://mdbtools.github.io/";
+    license = with lib.licenses; [
       gpl2Plus
       lgpl2
     ];
-    maintainers = [ ];
-    platforms = platforms.unix;
-    inherit (src.meta) homepage;
+    platforms = lib.platforms.unix;
   };
-}
+})
