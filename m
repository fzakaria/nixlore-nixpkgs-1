From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uboot: fix patchShebangs invocation
Date: Sat, 04 Nov 2023 08:27:12 +0000
Message-ID: <265411.patch.0fe8e5b5f0e8@nixpkgs.nixlore.dev>
In-Reply-To: <265411@nixpkgs.nixlore.dev>
References: <265411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265411/commits/0fe8e5b5f0e8669ad1ddd82705addea67d44c454
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts for Rockchip targets were moved to scripts/ upstream.
---
 pkgs/misc/uboot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 79e8fb53bcb6..376bcbb24474 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -64,7 +64,7 @@ let
 
     postPatch = ''
       patchShebangs tools
-      patchShebangs arch/arm/mach-rockchip
+      patchShebangs scripts
     '';
 
     nativeBuildInputs = [
