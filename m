From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hdr10plus_tool: use finalAttrs pattern
Date: Fri, 14 Mar 2025 20:28:48 +0000
Message-ID: <389931.patch.722f574543c9@nixpkgs.nixlore.dev>
In-Reply-To: <389931@nixpkgs.nixlore.dev>
References: <389931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389931/commits/722f574543c97fdd4b006205c87649d5161989af
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus_tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
index 784525fad02a..9299ac485af5 100644
--- a/pkgs/by-name/hd/hdr10plus_tool/package.nix
+++ b/pkgs/by-name/hd/hdr10plus_tool/package.nix
@@ -8,14 +8,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hdr10plus_tool";
   version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "quietvoid";
     repo = "hdr10plus_tool";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-eueB+ZrOrnySEwUpCTvC4qARCsDcHJhm088XepLTlOE=";
   };
 
@@ -43,4 +43,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ johnrtitor ];
     mainProgram = "hdr10plus_tool";
   };
-}
+})
