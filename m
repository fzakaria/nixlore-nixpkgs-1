From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/40] darwin."10.13.6".CommonCrypto: Add header
Date: Fri, 08 Dec 2023 22:33:29 +0000
Message-ID: <273017.patch.e16fd6d8f6fd@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/e16fd6d8f6fdea895c8a6a310f18909bcadb2df5
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../CommonCrypto/10.13.6.nix                  | 43 +++++++++++++++++++
 .../darwin/apple-source-releases/default.nix  |  4 +-
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix

diff --git a/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix
new file mode 100644
index 000000000000..91ba0ed2aaa6
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix
@@ -0,0 +1,43 @@
+{ lib, appleDerivation', stdenvNoCC }:
+
+appleDerivation' stdenvNoCC {
+  installPhase = ''
+    mkdir -p $out/include/CommonCrypto
+    cp include/* $out/include/CommonCrypto
+  '';
+
+  appleHeaders = ''
+    CommonCrypto/CommonBaseXX.h
+    CommonCrypto/CommonBigNum.h
+    CommonCrypto/CommonCMACSPI.h
+    CommonCrypto/CommonCRC.h
+    CommonCrypto/CommonCrypto.h
+    CommonCrypto/CommonCryptoError.h
+    CommonCrypto/CommonCryptoPriv.h
+    CommonCrypto/CommonCryptor.h
+    CommonCrypto/CommonCryptorSPI.h
+    CommonCrypto/CommonDH.h
+    CommonCrypto/CommonDigest.h
+    CommonCrypto/CommonDigestSPI.h
+    CommonCrypto/CommonECCryptor.h
+    CommonCrypto/CommonHMAC.h
+    CommonCrypto/CommonHMacSPI.h
+    CommonCrypto/CommonKeyDerivation.h
+    CommonCrypto/CommonKeyDerivationSPI.h
+    CommonCrypto/CommonNumerics.h
+    CommonCrypto/CommonRSACryptor.h
+    CommonCrypto/CommonRSACryptorSPI.h
+    CommonCrypto/CommonRandom.h
+    CommonCrypto/CommonRandomSPI.h
+    CommonCrypto/CommonSymmetricKeywrap.h
+    CommonCrypto/aes.h
+    CommonCrypto/lionCompat.h
+    CommonCrypto/module.modulemap
+  '';
+
+  meta = with lib; {
+    maintainers = with maintainers; [ copumpkin ];
+    platforms   = platforms.darwin;
+    license     = licenses.apsl20;
+  };
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4c233b2c5f69..e39c0630f6b1 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -333,7 +333,9 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     "10.13.6" = let applePackageMapping = namePath: applePackage''
                       self."10.13.6" # Have packages depend on each other
                                      # rather than previous versions.
-                      { }."${namePath}" or namePath;
+                      { CommonCrypto = "CommonCrypto/10.13.6.nix";
+                      }."${namePath}"
+                      or namePath;
                  in import ./macos-10.13.6.nix
                       { applePackage' = applePackageMapping; };
 }
