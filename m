From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: remove code for macOS < 11
Date: Mon, 06 Jan 2025 02:20:56 +0000
Message-ID: <371328.patch.0a72d910ec56@nixpkgs.nixlore.dev>
In-Reply-To: <371328@nixpkgs.nixlore.dev>
References: <371328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371328/commits/0a72d910ec56046bf77f8b16b1f8560540dfa127
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/botan/botan3-macos.patch        | 48 -------------------
 pkgs/development/libraries/botan/default.nix  |  2 -
 2 files changed, 50 deletions(-)
 delete mode 100644 pkgs/development/libraries/botan/botan3-macos.patch

diff --git a/pkgs/development/libraries/botan/botan3-macos.patch b/pkgs/development/libraries/botan/botan3-macos.patch
deleted file mode 100644
index 4fde08c32d3f..000000000000
--- a/pkgs/development/libraries/botan/botan3-macos.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/src/lib/prov/commoncrypto/commoncrypto_block.cpp b/src/lib/prov/commoncrypto/commoncrypto_block.cpp
-index a07fe118d..f059ee497 100644
---- a/src/lib/prov/commoncrypto/commoncrypto_block.cpp
-+++ b/src/lib/prov/commoncrypto/commoncrypto_block.cpp
-@@ -11,6 +11,7 @@
- #include <botan/hex.h>
- #include <botan/internal/commoncrypto_utils.h>
- 
-+#include <CommonCrypto/CommonCryptoError.h>
- #include <CommonCrypto/CommonCrypto.h>
- 
- namespace Botan {
-diff --git a/src/lib/prov/commoncrypto/commoncrypto_hash.cpp b/src/lib/prov/commoncrypto/commoncrypto_hash.cpp
-index 1fb79c419..faf9575c2 100644
---- a/src/lib/prov/commoncrypto/commoncrypto_hash.cpp
-+++ b/src/lib/prov/commoncrypto/commoncrypto_hash.cpp
-@@ -11,6 +11,7 @@
- #include <botan/internal/stl_util.h>
- #include <unordered_map>
- 
-+#include <CommonCrypto/CommonCryptoError.h>
- #include <CommonCrypto/CommonCrypto.h>
- 
- namespace Botan {
-diff --git a/src/lib/prov/commoncrypto/commoncrypto_utils.h b/src/lib/prov/commoncrypto/commoncrypto_utils.h
-index b1c7411fd..9becab2d1 100644
---- a/src/lib/prov/commoncrypto/commoncrypto_utils.h
-+++ b/src/lib/prov/commoncrypto/commoncrypto_utils.h
-@@ -10,6 +10,7 @@
- 
- #include <botan/sym_algo.h>
- 
-+#include <CommonCrypto/CommonCryptoError.h>
- #include <CommonCrypto/CommonCrypto.h>
- 
- namespace Botan {
-diff --git a/src/lib/rng/system_rng/system_rng.cpp b/src/lib/rng/system_rng/system_rng.cpp
-index b2f7b4c45..f4933b1e3 100644
---- a/src/lib/rng/system_rng/system_rng.cpp
-+++ b/src/lib/rng/system_rng/system_rng.cpp
-@@ -20,6 +20,7 @@
-    #include <bcrypt.h>
-    #include <windows.h>
- #elif defined(BOTAN_TARGET_OS_HAS_CCRANDOM)
-+   #include <CommonCrypto/CommonCryptoError.h>
-    #include <CommonCrypto/CommonRandom.h>
- #elif defined(BOTAN_TARGET_OS_HAS_ARC4RANDOM)
-    #include <stdlib.h>
diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index a5e72e4f64f0..3de632e7b2be 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -124,8 +124,6 @@ in
   botan3 = common {
     version = "3.6.1";
     hash = "sha256-fLhXXYjSMsdxdHadf54ku0REQWBYWYbuvWbnScuakIk=";
-    # this patch fixes build errors on MacOS with SDK 10.12, recheck to remove this again
-    patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./botan3-macos.patch ];
   };
 
   botan2 = common {
