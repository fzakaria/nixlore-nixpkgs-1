From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages_latest.v4l2loopback: fix build
Date: Wed, 22 Jan 2025 13:38:36 +0000
Message-ID: <375833.patch.b374b6347c30@nixpkgs.nixlore.dev>
In-Reply-To: <375833@nixpkgs.nixlore.dev>
References: <375833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375833/commits/b374b6347c30209cf4c0cbd6f2b6b3bc1d4f45d2
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/v4l2loopback/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index 9d38f55a7f58..9d6eded3f28e 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation {
   preBuild = ''
     substituteInPlace Makefile --replace "modules_install" "INSTALL_MOD_PATH=$out modules_install"
     sed -i '/depmod/d' Makefile
+    export buildRoot=.
   '';
 
   nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
