From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mbedtls: add patches for CVE-2023-45199 & CVE-2023-43615
Date: Sat, 02 Dec 2023 23:04:33 +0000
Message-ID: <271778.patch.d7887cf06be1@nixpkgs.nixlore.dev>
In-Reply-To: <271778@nixpkgs.nixlore.dev>
References: <271778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271778/commits/d7887cf06be1a65974efcf531e65fab155a07757
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mbedtls/3.4.0-CVE-2023-45199.patch        | 78 +++++++++++++++++++
 pkgs/development/libraries/mbedtls/3.nix      | 10 ++-
 .../development/libraries/mbedtls/generic.nix |  3 +-
 3 files changed, 89 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/mbedtls/3.4.0-CVE-2023-45199.patch

diff --git a/pkgs/development/libraries/mbedtls/3.4.0-CVE-2023-45199.patch b/pkgs/development/libraries/mbedtls/3.4.0-CVE-2023-45199.patch
new file mode 100644
index 000000000000..e114eb25ac36
--- /dev/null
+++ b/pkgs/development/libraries/mbedtls/3.4.0-CVE-2023-45199.patch
@@ -0,0 +1,78 @@
+Based on upstream 130938a80403647dc22a3e15ca442a500248647b, alterations
+mostly due to ecdh_psa_peerkey being renamed xxdh_psa_peerkey upstream
+
+--- a/library/ssl_tls12_client.c
++++ b/library/ssl_tls12_client.c
+@@ -1714,7 +1714,7 @@ static int ssl_parse_server_ecdh_params(mbedtls_ssl_context *ssl,
+                                         unsigned char *end)
+ {
+     uint16_t tls_id;
+-    uint8_t ecpoint_len;
++    size_t ecpoint_len;
+     mbedtls_ssl_handshake_params *handshake = ssl->handshake;
+     psa_ecc_family_t ec_psa_family = 0;
+     size_t ec_bits = 0;
+@@ -2039,7 +2039,7 @@ static int ssl_get_ecdh_params_from_cert(mbedtls_ssl_context *ssl)
+     ret = mbedtls_ecp_point_write_binary(&peer_key->grp, &peer_key->Q,
+                                          MBEDTLS_ECP_PF_UNCOMPRESSED, &olen,
+                                          ssl->handshake->ecdh_psa_peerkey,
+-                                         MBEDTLS_PSA_MAX_EC_PUBKEY_LENGTH);
++                                         sizeof(ssl->handshake->ecdh_psa_peerkey));
+ 
+     if (ret != 0) {
+         MBEDTLS_SSL_DEBUG_RET(1, ("mbedtls_ecp_point_write_binary"), ret);
+--- a/library/ssl_tls12_server.c
++++ b/library/ssl_tls12_server.c
+@@ -3667,22 +3667,32 @@ static int ssl_parse_client_key_exchange(mbedtls_ssl_context *ssl)
+         psa_status_t status = PSA_ERROR_GENERIC_ERROR;
+         mbedtls_ssl_handshake_params *handshake = ssl->handshake;
+ 
+-        MBEDTLS_SSL_DEBUG_MSG(1, ("Read the peer's public key."));
++        MBEDTLS_SSL_DEBUG_MSG(3, ("Read the peer's public key."));
+ 
+         /*
+          * We must have at least two bytes (1 for length, at least 1 for data)
+          */
+         if (buf_len < 2) {
+-            MBEDTLS_SSL_DEBUG_MSG(1, ("Invalid buffer length"));
+-            return MBEDTLS_ERR_ECP_BAD_INPUT_DATA;
++            MBEDTLS_SSL_DEBUG_MSG(1, ("Invalid buffer length: %" MBEDTLS_PRINTF_SIZET,
++                                      buf_len));
++            return MBEDTLS_ERR_SSL_HANDSHAKE_FAILURE;
+         }
+ 
+         if (data_len < 1 || data_len > buf_len) {
+-            MBEDTLS_SSL_DEBUG_MSG(1, ("Invalid data length"));
+-            return MBEDTLS_ERR_ECP_BAD_INPUT_DATA;
++            MBEDTLS_SSL_DEBUG_MSG(1, ("Invalid data length: %" MBEDTLS_PRINTF_SIZET
++                                      " > %" MBEDTLS_PRINTF_SIZET,
++                                      data_len, buf_len));
++            return MBEDTLS_ERR_SSL_HANDSHAKE_FAILURE;
+         }
+ 
+         /* Store peer's ECDH public key. */
++        if (data_len > sizeof(handshake->ecdh_psa_peerkey)) {
++            MBEDTLS_SSL_DEBUG_MSG(1, ("Invalid public key length: %" MBEDTLS_PRINTF_SIZET
++                                      " > %" MBEDTLS_PRINTF_SIZET,
++                                      data_len,
++                                      sizeof(handshake->ecdh_psa_peerkey)));
++            return MBEDTLS_ERR_SSL_HANDSHAKE_FAILURE;
++        }
+         memcpy(handshake->ecdh_psa_peerkey, p, data_len);
+         handshake->ecdh_psa_peerkey_len = data_len;
+ 
+--- a/library/ssl_tls13_generic.c
++++ b/library/ssl_tls13_generic.c
+@@ -1447,6 +1447,12 @@ int mbedtls_ssl_tls13_read_public_ecdhe_share(mbedtls_ssl_context *ssl,
+     MBEDTLS_SSL_CHK_BUF_READ_PTR(p, end, peerkey_len);
+ 
+     /* Store peer's ECDH public key. */
++    if (peerkey_len > sizeof(handshake->ecdh_psa_peerkey)) {
++        MBEDTLS_SSL_DEBUG_MSG(1, ("Invalid public key length: %u > %" MBEDTLS_PRINTF_SIZET,
++                                  (unsigned) peerkey_len,
++                                  sizeof(handshake->ecdh_psa_peerkey)));
++        return MBEDTLS_ERR_SSL_HANDSHAKE_FAILURE;
++    }
+     memcpy(handshake->ecdh_psa_peerkey, p, peerkey_len);
+     handshake->ecdh_psa_peerkey_len = peerkey_len;
+ 
diff --git a/pkgs/development/libraries/mbedtls/3.nix b/pkgs/development/libraries/mbedtls/3.nix
index 67269717bb99..b3a07c8d4309 100644
--- a/pkgs/development/libraries/mbedtls/3.nix
+++ b/pkgs/development/libraries/mbedtls/3.nix
@@ -1,6 +1,14 @@
-{ callPackage }:
+{ callPackage, fetchpatch }:
 
 callPackage ./generic.nix {
   version = "3.4.0";
   hash = "sha256-1YA4hp/VEjph5k0qJqhhH4nBbTP3Qu2pl7WpuvPkVfg=";
+  patches = [
+    ./3.4.0-CVE-2023-45199.patch
+    (fetchpatch {
+      name = "CVE-2023-43615.patch";
+      url = "https://github.com/Mbed-TLS/mbedtls/commit/faf0b8604ac49456b0cff7a34ad27485ca145cce.patch";
+      hash = "sha256-GFx+7TmhthRbwBnTgTdNhokftsGwIY7cQGhxKf3WZcE=";
+    })
+  ];
 }
diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index adc46adb75fb..3186f1982b40 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -3,6 +3,7 @@
 , version
 , hash
 , fetchFromGitHub
+, patches ? []
 
 , cmake
 , ninja
@@ -14,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "mbedtls";
-  inherit version;
+  inherit version patches;
 
   src = fetchFromGitHub {
     owner = "Mbed-TLS";
