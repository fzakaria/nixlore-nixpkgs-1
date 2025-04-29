From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl: add loongarch64-linux support
Date: Tue, 29 Apr 2025 14:08:53 +0000
Message-ID: <402833.patch.6dcaf56fb471@nixpkgs.nixlore.dev>
In-Reply-To: <402833@nixpkgs.nixlore.dev>
References: <402833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402833/commits/6dcaf56fb471484bb8724b8607ecb3855903f832
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 9e0492c802b3..00bf49f5dc25 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -174,5 +174,20 @@ in
   libressl_4_0 = generic {
     version = "4.0.0";
     hash = "sha256-TYQZVfCsw9/HHQ49018oOvRhIiNQ4mhD/qlzHAJGoeQ=";
+    # Fixes build on loongarch64
+    # https://github.com/libressl/portable/pull/1146
+    patches = [
+      (fetchpatch {
+        name = "0100-ALT-basic-loongarch64-support.patch";
+        url = "https://git.altlinux.org/gears/L/LibreSSL.git?p=LibreSSL.git;a=blob_plain;f=patches/0100-ALT-basic-loongarch64-support.patch;hb=70ddea860b8b62531bd3968bf4d7a5c4b7086776";
+        stripLen = 2;
+        extraPrefix = "";
+        postFetch = ''
+          substituteInPlace "$out" \
+            --replace-fail "a//dev/null" "/dev/null"
+        '';
+        hash = "sha256-dEdtmHHiR7twAqgebXv1Owle/KYCak71NhDCp0PdseU=";
+      })
+    ];
   };
 }
