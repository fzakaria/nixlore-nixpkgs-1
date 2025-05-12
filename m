From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kickoff: use `finalAttrs`
Date: Mon, 12 May 2025 17:33:10 +0000
Message-ID: <406511.patch.cd7bb909278d@nixpkgs.nixlore.dev>
In-Reply-To: <406511@nixpkgs.nixlore.dev>
References: <406511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406511/commits/cd7bb909278dab715a3c40cf44280280f30bf8d3
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kickoff/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kickoff/package.nix b/pkgs/by-name/ki/kickoff/package.nix
index b26cc42c6b4d..f790145141fd 100644
--- a/pkgs/by-name/ki/kickoff/package.nix
+++ b/pkgs/by-name/ki/kickoff/package.nix
@@ -9,14 +9,14 @@
   makeWrapper,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kickoff";
   version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "j0ru";
     repo = "kickoff";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-V4MkVjg5Q8eAJ80V/4SvEIwjVy35/HVewaR1caYLguw=";
   };
 
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${libPath}"
+    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${finalAttrs.libPath}"
   '';
 
   meta = with lib; {
@@ -49,4 +49,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ pyxels ];
     platforms = platforms.linux;
   };
-}
+})
