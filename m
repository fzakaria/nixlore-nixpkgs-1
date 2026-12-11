From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] linuxPackages.jool: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:29:57 +0000
Message-ID: <601014.patch.e2d4f944de93@nixpkgs.nixlore.dev>
In-Reply-To: <601014@nixpkgs.nixlore.dev>
References: <601014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601014/commits/e2d4f944de9384cc202f60137f9c46f3fac5137c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/jool/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/jool/default.nix b/pkgs/os-specific/linux/jool/default.nix
index ce51323cffe4..da4b0fbf9088 100644
--- a/pkgs/os-specific/linux/jool/default.nix
+++ b/pkgs/os-specific/linux/jool/default.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
   hardeningDisable = [ "pic" ];
 
@@ -35,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "-C src/mod"
+    "-C"
+    "src/mod"
     "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
