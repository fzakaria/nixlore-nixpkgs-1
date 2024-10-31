From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btop: apple-sdk_11 -> apple-sdk_15
Date: Thu, 31 Oct 2024 15:01:56 +0000
Message-ID: <352630.patch.e04f0c4897cc@nixpkgs.nixlore.dev>
In-Reply-To: <352630@nixpkgs.nixlore.dev>
References: <352630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352630/commits/e04f0c4897cc264c4e1a9457fd06ff2c1ff511e1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/btop/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index 6d4444e3204b..ffcf0b6be42e 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -8,10 +8,11 @@
   btop,
   testers,
   autoAddDriverRunpath,
-  apple-sdk_11,
+  apple-sdk_15,
   cudaSupport ? config.cudaSupport,
   rocmSupport ? config.rocmSupport,
   rocmPackages,
+  darwinMinVersionHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +35,8 @@ stdenv.mkDerivation rec {
     ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_11
+    apple-sdk_15
+    (darwinMinVersionHook "10.15")
   ];
 
   installFlags = [ "PREFIX=$(out)" ];
