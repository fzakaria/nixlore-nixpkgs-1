From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.rtl8821ce: fix build
Date: Wed, 22 Jan 2025 13:58:47 +0000
Message-ID: <375844.patch.54552ffe8f3e@nixpkgs.nixlore.dev>
In-Reply-To: <375844@nixpkgs.nixlore.dev>
References: <375844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375844/commits/54552ffe8f3e5c3bab5448fb1a35c9345430c251
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index 67046b28c9ab..a2ee52abc33e 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -19,9 +19,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "pic" ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=incompatible-pointer-types"
+    ];
+  };
+
   nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
   makeFlags = kernel.makeFlags;
 
+  preBuild = ''
+    export buildRoot=.
+  '';
+
   prePatch = ''
     substituteInPlace ./Makefile \
       --replace /lib/modules/ "${kernel.dev}/lib/modules/" \
