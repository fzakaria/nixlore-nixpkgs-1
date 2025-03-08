From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compress-drv: passthru passthru and meta
Date: Sat, 08 Mar 2025 20:01:36 +0000
Message-ID: <388282.patch.2d9123a3f675@nixpkgs.nixlore.dev>
In-Reply-To: <388282@nixpkgs.nixlore.dev>
References: <388282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388282/commits/2d9123a3f67538409ac91162ec08f2c2851baa42
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for for example services.nextcloud.package as otherwise
config.services.nextcloud.package.packages would break.
---
 pkgs/build-support/compress-drv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
index beb7412ee648..47987f171892 100644
--- a/pkgs/build-support/compress-drv/default.nix
+++ b/pkgs/build-support/compress-drv/default.nix
@@ -80,6 +80,8 @@ runCommand "${drv.name}-compressed"
   (
     (lib.optionalAttrs (drv ? pname) { inherit (drv) pname; })
     // (lib.optionalAttrs (drv ? version) { inherit (drv) version; })
+    // (lib.optionalAttrs (drv ? passthru) { inherit (drv) passthru; })
+    // (lib.optionalAttrs (drv ? meta) { inherit (drv) meta; })
   )
   ''
     mkdir $out
