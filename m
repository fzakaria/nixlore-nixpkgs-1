From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.openrazer: fix build
Date: Wed, 22 Jan 2025 13:56:08 +0000
Message-ID: <375843.patch.8cba80de9fad@nixpkgs.nixlore.dev>
In-Reply-To: <375843@nixpkgs.nixlore.dev>
References: <375843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375843/commits/8cba80de9fadea047c1d2660af86b96b00cbd2b6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openrazer/driver.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
index 38b4312cc31f..da5974bd5c66 100644
--- a/pkgs/os-specific/linux/openrazer/driver.nix
+++ b/pkgs/os-specific/linux/openrazer/driver.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (
       "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     ];
 
+    preBuild = ''
+      export buildRoot=.
+    '';
+
     installPhase = ''
       runHook preInstall
 
