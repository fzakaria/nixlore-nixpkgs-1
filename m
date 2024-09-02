From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] edk2: add loongarch64 support
Date: Mon, 02 Sep 2024 09:02:21 +0000
Message-ID: <338966.patch.79f9ec103330@nixpkgs.nixlore.dev>
In-Reply-To: <338966@nixpkgs.nixlore.dev>
References: <338966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338966/commits/79f9ec1033309fde1dba5e5f2fa76448eb4847ee
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream had this for some time, let's just enable building it.
---
 pkgs/by-name/ed/edk2/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index b6946ea11949..0f50c45e6487 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -23,6 +23,8 @@ else if stdenv.isAarch64 then
   "AARCH64"
 else if stdenv.hostPlatform.isRiscV64 then
   "RISCV64"
+else if stdenv.hostPlatform.isLoongArch64 then
+  "LOONGARCH64"
 else
   throw "Unsupported architecture";
 
@@ -128,7 +130,7 @@ edk2 = stdenv.mkDerivation {
     homepage = "https://github.com/tianocore/tianocore.github.io/wiki/EDK-II/";
     changelog = "https://github.com/tianocore/edk2/releases/tag/edk2-stable${edk2.version}";
     license = lib.licenses.bsd2;
-    platforms = with lib.platforms; aarch64 ++ arm ++ i686 ++ x86_64 ++ riscv64;
+    platforms = with lib.platforms; aarch64 ++ arm ++ i686 ++ x86_64 ++ loongarch64 ++ riscv64;
     maintainers = [ lib.maintainers.mjoerg ];
   };
 
