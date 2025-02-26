From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmatrix: refactor and adopt
Date: Wed, 26 Feb 2025 09:53:02 +0000
Message-ID: <385212.patch.c8847c9f651f@nixpkgs.nixlore.dev>
In-Reply-To: <385212@nixpkgs.nixlore.dev>
References: <385212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385212/commits/c8847c9f651f1bd8f234dc3ecd948011ba3bcc83
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmatrix/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cm/cmatrix/package.nix b/pkgs/by-name/cm/cmatrix/package.nix
index 756cc96e8987..af5c949c7495 100644
--- a/pkgs/by-name/cm/cmatrix/package.nix
+++ b/pkgs/by-name/cm/cmatrix/package.nix
@@ -4,32 +4,38 @@
   fetchFromGitHub,
   autoreconfHook,
   ncurses,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cmatrix";
   version = "2.0";
 
   src = fetchFromGitHub {
     owner = "abishekvashok";
     repo = "cmatrix";
-    rev = "v${version}";
-    sha256 = "1h9jz4m4s5l8c3figaq46ja0km1gimrkfxm4dg7mf4s84icmasbm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dWlVWSRIE1fPa6R2N3ONL9QJlDQEqxfdYIgWTSr5MsE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ ncurses ];
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
+  meta = {
     description = "Simulates the falling characters theme from The Matrix movie";
-    license = licenses.gpl3;
     longDescription = ''
       CMatrix simulates the display from "The Matrix" and is based
       on the screensaver from the movie's website.
     '';
     homepage = "https://github.com/abishekvashok/cmatrix";
+    changelog = "https://github.com/abishekvashok/cmatrix/releases/tag/v${finalAttrs.version}";
     platforms = ncurses.meta.platforms;
-    maintainers = [ ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Tert0 ];
     mainProgram = "cmatrix";
   };
-}
+})
