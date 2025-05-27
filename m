From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] solarus-quest-editor: use finalAttrs
Date: Tue, 27 May 2025 16:22:54 +0000
Message-ID: <411457.patch.22917c167018@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/22917c1670184a483798e38880b40bcfc59e4c7c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/so/solarus-quest-editor/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
index 2a7a9a614df4..5606c953450c 100644
--- a/pkgs/by-name/so/solarus-quest-editor/package.nix
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -33,14 +33,14 @@ let
     wrapQtAppsHook
     ;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "solarus-quest-editor";
   version = "2.0.0";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
-    repo = pname;
-    rev = "v${version}";
+    repo = "solarus-quest-editor";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-GTslxValldReWGb3x67zRPrvQUuCO/HQSXOEQlJfAmw=";
   };
 
@@ -82,5 +82,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-
-}
+})
