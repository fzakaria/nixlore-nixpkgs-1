From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] swtpm: add patch for openssl 4.1
Date: Thu, 10 Dec 2026 21:06:08 +0000
Message-ID: <600497.patch.1a83993dd140@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/1a83993dd140357ed15196bd479fd8a47bfa5349
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210608.gkKV4FO24FJmyunG3U1ob21oHCDy87EG6J4LTEX6RLM@z>

swtpm uses an api that openssl 4.1 deprecated, and relies on some output
that openssl 4.1 changed in tests. we're upstreaming these changes in
https://redirect.github.com/stefanberger/swtpm/pull/1206, and vendor
these changes as a patch until then.
---
 pkgs/by-name/sw/swtpm/openssl4.1-compat.patch | 132 ++++++++++++++++++
 pkgs/by-name/sw/swtpm/package.nix             |   4 +-
 2 files changed, 135 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sw/swtpm/openssl4.1-compat.patch

diff --git a/pkgs/by-name/sw/swtpm/openssl4.1-compat.patch b/pkgs/by-name/sw/swtpm/openssl4.1-compat.patch
new file mode 100644
index 000000000000..6805336fb91e
--- /dev/null
+++ b/pkgs/by-name/sw/swtpm/openssl4.1-compat.patch
@@ -0,0 +1,132 @@
+From 9960c8829ef71dd58b655c6815c48cace2d78e63 Mon Sep 17 00:00:00 2001
+From: whispers <whispersofthedawn@duck.com>
+Date: Thu, 10 Dec 2026 12:28:45 -0500
+Subject: [PATCH 1/2] swtpm_setup: use ASN1_STRING_get_length when available
+
+openssl 4.1 deprecates
+
+    int ASN1_STRING_length(ASN1_STRING *x);
+
+in favor of the newly added
+
+    size_t ASN1_STRING_get_length(const ASN1_STRING *x);
+
+since swtpm uses -Werror by default, this causes swtpm to fail to build
+in openssl 4.1 and newer. in order to work around this, we check for the
+presence of the new symbol in the configure script and use it when
+available, and keep the existing code when it isn't.
+
+Signed-off-by: whispers <whispersofthedawn@duck.com>
+---
+ configure.ac                  | 5 +++++
+ src/swtpm_setup/swtpm_setup.c | 6 +++++-
+ 2 files changed, 10 insertions(+), 1 deletion(-)
+
+diff --git a/configure.ac b/configure.ac
+index f3047f1..291aef8 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -129,6 +129,11 @@ AS_CASE([$cryptolib],[openssl],
+         [AC_DEFINE_UNQUOTED([HAVE_OPENSSL_FIPS_MODE_SET_API], 1,
+             [whether FIPS_mode_set API is available])]
+     )
++    AC_CHECK_LIB(crypto,
++         [ASN1_STRING_get_length],
++         [AC_DEFINE_UNQUOTED([HAVE_OPENSSL_ASN1_STRING_GET_LENGTH_API], 1,
++                             [whether ASN1_STRING_get_length API is available])]
++    )
+     ],
+ )
+ 
+diff --git a/src/swtpm_setup/swtpm_setup.c b/src/swtpm_setup/swtpm_setup.c
+index 5045a49..0733202 100644
+--- a/src/swtpm_setup/swtpm_setup.c
++++ b/src/swtpm_setup/swtpm_setup.c
+@@ -438,7 +438,11 @@ static int tpm2_extract_certificate_data(const gchar *certdata, size_t certdata_
+         goto cleanup;
+     }
+ 
+-    ecd->id_len = min((size_t)ASN1_STRING_length(os), sizeof(ecd->id));
++    #if defined(HAVE_OPENSSL_ASN1_STRING_GET_LENGTH_API)
++        ecd->id_len = min(ASN1_STRING_get_length(os), sizeof(ecd->id));
++    #else
++        ecd->id_len = min((size_t)ASN1_STRING_length(os), sizeof(ecd->id));
++    #endif
+     memcpy(ecd->id, ASN1_STRING_get0_data(os), ecd->id_len);
+ 
+     serial = X509_get0_serialNumber(cert);
+-- 
+2.56.1
+
+
+From 230094ada66a3fdb0405a2fc4ac96e1d9ae650f4 Mon Sep 17 00:00:00 2001
+From: whispers <whispersofthedawn@duck.com>
+Date: Thu, 10 Dec 2026 12:55:39 -0500
+Subject: [PATCH 2/2] tests: adjust string matching for nist p-curves under
+ openssl 4.1
+
+openssl 4.1 prints "Public-Key: (256 bit field, 128 bit security level)"
+instead of "Public-Key: (256 bit)" and similar, breaking
+_test_tpm2_swtpm_cert and test_tpm2_swtpm_setup_check_certs. we can
+instead match the ASN1 OID, which is stable across openssl versions.
+
+Signed-off-by: whispers <whispersofthedawn@duck.com>
+---
+ tests/_test_tpm2_swtpm_cert             | 6 +++---
+ tests/test_tpm2_swtpm_setup_check_certs | 6 +++---
+ 2 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/tests/_test_tpm2_swtpm_cert b/tests/_test_tpm2_swtpm_cert
+index 0df4922..c489a7f 100755
+--- a/tests/_test_tpm2_swtpm_cert
++++ b/tests/_test_tpm2_swtpm_cert
+@@ -115,7 +115,7 @@ fi
+ 
+ check_cert "${cert}" "${PARAM_CERT_SIZES[$((TC++))]}" \
+ 	"Serial Number: 1 (0x1)" \
+-	"Public-Key: (256 bit)" \
++	"ASN1 OID: prime256v1" \
+ 	"CA:FALSE" \
+ 	"Endorsement Key Certificate" \
+ 	"Key Agreement" \
+@@ -158,7 +158,7 @@ fi
+ 
+ check_cert "${cert}" "${PARAM_CERT_SIZES[$((TC++))]}" \
+ 	"Serial Number: 1 (0x1)" \
+-	"Public-Key: (256 bit)" \
++	"ASN1 OID: prime256v1" \
+ 	"CA:FALSE" \
+ 	"Endorsement Key Certificate" \
+ 	"Key Agreement" \
+@@ -275,7 +275,7 @@ fi
+ 
+ check_cert "${cert}" "${PARAM_CERT_SIZES[$((TC++))]}" \
+ 	"Serial Number: 12 (0xc)" \
+-	"Public-Key: (256 bit)" \
++	"ASN1 OID: prime256v1" \
+ 	"CA:FALSE" \
+ 	"Platform Attribute Certificate" \
+ 	"Key Agreement" \
+diff --git a/tests/test_tpm2_swtpm_setup_check_certs b/tests/test_tpm2_swtpm_setup_check_certs
+index 1f30aeb..d657e0c 100755
+--- a/tests/test_tpm2_swtpm_setup_check_certs
++++ b/tests/test_tpm2_swtpm_setup_check_certs
+@@ -242,12 +242,12 @@ fi
+ 
+ swtpm_setup_run "${WORKDIR}" "${USER_CERTSDIR}" "${TPM2_CREATEEK}" \
+ 	"rsa2048" "Public-Key: (2048 bit)" \
+-	"ecc_nist_p256" "Public-Key: (256 bit)"
++	"ecc_nist_p256" "ASN1 OID: prime256v1"
+ echo -e "Test 1: OK\n"
+ 
+ swtpm_setup_run "${WORKDIR}" "${USER_CERTSDIR}" "${TPM2_CREATEEK}" \
+-	"ecc_nist_p384" "Public-Key: (384 bit)" \
+-	"ecc_nist_p521" "Public-Key: (521 bit)"
++	"ecc_nist_p384" "ASN1 OID: secp384r1" \
++	"ecc_nist_p521" "ASN1 OID: secp521r1"
+ echo -e "Test 2: OK\n"
+ 
+ swtpm_setup_run "${WORKDIR}" "${USER_CERTSDIR}" "${TPM2_CREATEEK}" \
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index ecd1572b9232..6050d81af2ad 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   libtasn1,
@@ -38,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5DeOZRIDvjhdP9d/7Ttp1sdYqxwQ03srswhAtC8A2gM=";
   };
 
+  # https://github.com/stefanberger/swtpm/pull/1206
+  patches = [ ./openssl4.1-compat.patch ];
+
   nativeBuildInputs = [
     pkg-config
     unixtools.netstat
