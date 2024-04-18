From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nh: coerce flake option to string
Date: Thu, 18 Apr 2024 08:12:48 +0000
Message-ID: <305004.patch.d3b627a443f4@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004/commits/d3b627a443f43f77d5e2165c70818c12be5031af
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index c42fb2fc724a..fd4d14d5446a 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -17,6 +17,7 @@ in
     flake = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
       default = null;
+      apply = toString;
       description = ''
         The path that will be used for the `FLAKE` environment variable.
 
