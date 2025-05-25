From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rlwrap: 0.46.1 -> 0.46.2
Date: Sun, 25 May 2025 12:39:43 +0000
Message-ID: <410783.patch.1acc2271831c@nixpkgs.nixlore.dev>
In-Reply-To: <410783@nixpkgs.nixlore.dev>
References: <410783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410783/commits/1acc2271831ced3d6efdecc31de6fe7376b1d4d2
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hanslub42/rlwrap/raw/refs/tags/v0.46.2/NEWS
https://github.com/hanslub42/rlwrap/compare/refs/tags/0.46.1...refs/tags/v0.46.2
---
 pkgs/by-name/rl/rlwrap/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/rl/rlwrap/package.nix b/pkgs/by-name/rl/rlwrap/package.nix
index 5d465fac3472..83757a61cb5f 100644
--- a/pkgs/by-name/rl/rlwrap/package.nix
+++ b/pkgs/by-name/rl/rlwrap/package.nix
@@ -7,22 +7,17 @@
   readline,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rlwrap";
-  version = "0.46.1";
+  version = "0.46.2";
 
   src = fetchFromGitHub {
     owner = "hanslub42";
     repo = "rlwrap";
-    rev = version;
-    sha256 = "sha256-yKJXfdxfaCsmPtI0KmTzfFKY+evUuytomVrLsSCYDGo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-05q24Y097GCcipXEPTbel/YIAtQl4jDyA9JFjDDM41Y=";
   };
 
-  postPatch = ''
-    substituteInPlace src/readline.c \
-      --replace "if(*p >= 0 && *p < ' ')" "if(*p >= 0 && (*p >= 0) && (*p < ' '))"
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     perl
@@ -35,9 +30,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Readline wrapper for console programs";
     homepage = "https://github.com/hanslub42/rlwrap";
+    changelog = "https://github.com/hanslub42/rlwrap/raw/refs/tags/v${finalAttrs.version}/NEWS";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ jlesquembre ];
     mainProgram = "rlwrap";
   };
-}
+})
