From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] wolfssl: add patches for CVE-2024-0901 & CVE-2024-1545
Date: Sat, 30 Mar 2024 21:33:10 +0000
Message-ID: <300325.patch.8dbe5d189ab0@nixpkgs.nixlore.dev>
In-Reply-To: <300325@nixpkgs.nixlore.dev>
References: <300325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300325/commits/8dbe5d189ab0dc416dda6bef49c338cedf7e9dd5
X-GitHub-Login: florentinl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all three security issues mentioned in 5.7.0's release notes,
CVE-2024-0901 is significant, CVE-2024-1545 (+ its eddsa variant)
have admittedly limited value in patching because the added
mitigation is disabled by default (as in 5.7.0)
---
 .../development/libraries/wolfssl/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index 60a6e10c8334..0478b5359b09 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , Security
 , autoreconfHook
 , util-linux
@@ -23,6 +24,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HXl8GgngC1J8Dlt7fXBrVRa+IV7thVr+MIpeuf3Khcg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-0901.patch";
+      url = "https://github.com/wolfSSL/wolfssl/commit/9db20774d8abe0725734d48090bd4f650a477b8a.patch";
+      hash = "sha256-tO0fVBtEuvoJLUgDwjz3otk4yj1txASXEt0c0Rf9g3Q=";
+    })
+    # simply adds an optional rowhammer-resistant mode for RSA decryption,
+    # *not enabled by default*
+    (fetchpatch {
+      name = "CVE-2024-1545.patch";
+      url = "https://github.com/wolfSSL/wolfssl/commit/de4a6f9e00f6fbcaa7e20ed7bd89b5d50179e634.patch";
+      hash = "sha256-6DctT4GSBDqVeON9QsTsxVXTLD20zE64uUxGTZZFl5M=";
+    })
+    # CVE-2024-1545, but for eddsa
+    (fetchpatch {
+      name = "eddsa-check-priv.patch";
+      url = "https://github.com/wolfSSL/wolfssl/commit/c8d0bb0bd8fcd3dd177ec04e9a659a006df51b73.patch";
+      hash = "sha256-YlGBilR1pgH7BVuvL/liwOtgx/f+1troyV9Rl6Ftkr4=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs ./scripts
     # ocsp stapling tests require network access, so skip them
