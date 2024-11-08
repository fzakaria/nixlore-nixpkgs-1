From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/castopod: pin to php 8.2
Date: Fri, 08 Nov 2024 19:23:30 +0000
Message-ID: <354568.patch.52aad27d73d2@nixpkgs.nixlore.dev>
In-Reply-To: <354568@nixpkgs.nixlore.dev>
References: <354568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354568/commits/52aad27d73d21ea8f92d27416f8388c6f1405c2d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pretty outdated, so I'm not sure if it'll work with PHP
8.3, let's keep it on 8.2 for now until the maintainers update it.
---
 nixos/modules/services/web-apps/castopod.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
index d3750c3dd393..e60a9b3b1fb7 100644
--- a/nixos/modules/services/web-apps/castopod.nix
+++ b/nixos/modules/services/web-apps/castopod.nix
@@ -6,7 +6,7 @@ let
   user = "castopod";
 
   # https://docs.castopod.org/getting-started/install.html#requirements
-  phpPackage = pkgs.php.withExtensions ({ enabled, all }: with all; [
+  phpPackage = pkgs.php82.withExtensions ({ enabled, all }: with all; [
     intl
     curl
     mbstring
