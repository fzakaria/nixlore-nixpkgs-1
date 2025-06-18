From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fuse3: don't check udev rules on musl to avoid infinite recursion
Date: Wed, 18 Jun 2025 15:50:51 +0000
Message-ID: <417899.patch.8af813b109d5@nixpkgs.nixlore.dev>
In-Reply-To: <417899@nixpkgs.nixlore.dev>
References: <417899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417899/commits/8af813b109d5449f816a438b9e1e0a5b23a5a6e9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fuse/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 617a86debe01..5a98a21e46c8 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -61,8 +61,8 @@ stdenv.mkDerivation rec {
         meson
         ninja
         pkg-config
-        udevCheckHook
       ]
+      ++ lib.optionals (!stdenv.hostPlatform.isMusl) [ udevCheckHook ] # inf rec on musl, so skip
     else
       [
         autoreconfHook
