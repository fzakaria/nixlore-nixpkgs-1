From: "leoperegrino" <55335068+leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose: fix `rm` command argument
Date: Mon, 24 Mar 2025 20:44:38 +0000
Message-ID: <392853.patch.a483ac928d51@nixpkgs.nixlore.dev>
In-Reply-To: <392853@nixpkgs.nixlore.dev>
References: <392853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392853/commits/a483ac928d5188b9946b68e3786f4295265f5ad2
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`e2e` package is actually under the `pkg` directory
---
 pkgs/applications/virtualization/docker/compose.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index 392171eb58bb..a72c1c7524c9 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   postPatch = ''
     # entirely separate package that breaks the build
-    rm -rf e2e/
+    rm -rf pkg/e2e/
   '';
 
   vendorHash = "sha256-ISX+PpjapST9d/rFP0SPlFYyPb5NcwwQT6mhb1H1qEE=";
