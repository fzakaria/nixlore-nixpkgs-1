From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] filebrowser: 2.32.0: pin nodejs to v22, pnpm to v9. fix src for frontend
Date: Wed, 26 Mar 2025 19:54:13 +0000
Message-ID: <393487.patch.eaa601a6e356@nixpkgs.nixlore.dev>
In-Reply-To: <393487@nixpkgs.nixlore.dev>
References: <393487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393487/commits/eaa601a6e3566e562bf596b227829e077b37b438
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 8b5f78c90171..4ce239006d9b 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -4,13 +4,16 @@
   fetchFromGitHub,
   buildGo123Module,
 
-  nodejs,
-  pnpm,
+  nodejs_22,
+  pnpm_9,
 }:
 
 let
   version = "2.32.0";
 
+  pnpm = pnpm_9;
+  nodejs = nodejs_22;
+
   src = fetchFromGitHub {
     owner = "filebrowser";
     repo = "filebrowser";
@@ -30,9 +33,9 @@ let
     pnpmRoot = "frontend";
 
     pnpmDeps = pnpm.fetchDeps {
-      inherit (finalAttrs) pname version;
-      sourceRoot = "${finalAttrs.pnpmRoot}";
-      hash = "sha256-rjV6DwLrT+52BSjV08rWKYtZBhhmJd6M+MVxd/ypZVE=";
+      inherit (finalAttrs) pname version src;
+      sourceRoot = "${src.name}/frontend";
+      hash = "sha256-L3cKAp0vvLW5QPz6vYTtZwzuIN70EObU3SyJOlA0Ehc=";
     };
 
     installPhase = ''
