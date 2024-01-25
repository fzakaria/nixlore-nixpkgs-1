From: "Caleb Chase" <caleb@chasecaleb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauce-connect: use update script
Date: Thu, 25 Jan 2024 15:11:27 +0000
Message-ID: <283788.patch.165c6e3067f0@nixpkgs.nixlore.dev>
In-Reply-To: <283788@nixpkgs.nixlore.dev>
References: <283788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283788/commits/165c6e3067f0d3114823f15058182c7da75a510c
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously wrote an update script for this package but overlooked
configuring passthru.updateScript in order for it to be used.
---
 pkgs/development/tools/sauce-connect/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
index ef47a2e318cd..0cdec6a477c2 100644
--- a/pkgs/development/tools/sauce-connect/default.nix
+++ b/pkgs/development/tools/sauce-connect/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
       };
       aarch64-darwin = passthru.sources.x86_64-darwin;
     };
+    updateScript = ./update.sh;
   };
 
   src = passthru.sources.${stdenv.hostPlatform.system}
