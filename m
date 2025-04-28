From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tbb_2020: 2020.3 -> 2020.3.3
Date: Mon, 28 Apr 2025 08:58:42 +0000
Message-ID: <402480.patch.79870dbb9019@nixpkgs.nixlore.dev>
In-Reply-To: <402480@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480/commits/79870dbb90191c70ca2e0bebb1845f322ad634f3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbb_2020/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tb/tbb_2020/package.nix b/pkgs/by-name/tb/tbb_2020/package.nix
index 317594329ba4..a5d6b0fbb235 100644
--- a/pkgs/by-name/tb/tbb_2020/package.nix
+++ b/pkgs/by-name/tb/tbb_2020/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tbb";
-  version = "2020.3";
+  version = "2020.3.3";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "oneapi-src";
     repo = "oneTBB";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-prO2O5hd+Wz5iA0vfrqmyHFr0Ptzk64so5KpSpvuKmU=";
+    hash = "sha256-pCZpQ+t7dDzuS4vhlfSVLwieI0iSQHukXb8Nk5kMMBo=";
   };
 
   patches = [
@@ -36,14 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-xp8J/il855VTFIKCN/bFtf+vif6HzcVl4t4/L9nW/xk=";
     })
 
-    # Fixes build with upcoming gcc-13:
-    #  https://github.com/oneapi-src/oneTBB/pull/833
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/oneapi-src/oneTBB/pull/833/commits/c18342ba667d1f33f5e9a773aa86b091a9694b97.patch";
-      hash = "sha256-LWgf7Rm6Zp4TJdvMqnAkoAebbVS+WV2kB+4iY6jRka4=";
-    })
-
     # Fixes build for aarch64-darwin
     (fetchpatch {
       name = "aarch64-darwin.patch";
