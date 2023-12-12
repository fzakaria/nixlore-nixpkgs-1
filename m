From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] oci-containers: allow imageFile to be a path rather than package
Date: Tue, 12 Dec 2023 08:47:32 +0000
Message-ID: <273738.patch.dbdf70a4fa6b@nixpkgs.nixlore.dev>
In-Reply-To: <273738@nixpkgs.nixlore.dev>
References: <273738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273738/commits/dbdf70a4fa6bce05cd590a45d985b3a6938961bc
X-GitHub-Login: Sereja313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages are coercible to string, and strings allow to set explicit paths, such
as closures deployed separately from the system profile.
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a4a40346f093..49699ef6edf2 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -19,7 +19,7 @@ let
         };
 
         imageFile = mkOption {
-          type = with types; nullOr package;
+          type = with types; nullOr path;
           default = null;
           description = lib.mdDoc ''
             Path to an image file to load before running the image. This can
