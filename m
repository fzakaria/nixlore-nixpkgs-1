From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] darwin.libiconv: use `EOF` instead of `-header` for the herdoc
Date: Thu, 10 Oct 2024 22:38:22 +0000
Message-ID: <347814.patch.9af3511fb213@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/9af3511fb213ebefa1536845b4ad5028f0fe31ca
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libiconv/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
index 7e1f0b8e5885..96a69094c0c2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
@@ -36,11 +36,11 @@ mkAppleDerivation (finalAttrs: {
   postPatch =
     ''
       # Work around unnecessary private API usage in libcharset.
-      mkdir -p libcharset/os && cat <<-header > libcharset/os/variant_private.h
+      mkdir -p libcharset/os && cat <<EOF > libcharset/os/variant_private.h
         #pragma once
         #include <stdbool.h>
         static inline bool os_variant_has_internal_content(const char*) { return false; }
-      header
+      EOF
 
       # Add additional test cases found while working on packaging libiconv in nixpkgs.
       cp ${./nixpkgs_test.c} tests/libiconv/nixpkgs_test.c
