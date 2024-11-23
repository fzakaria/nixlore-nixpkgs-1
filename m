From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbedtls: remove obsolete GCC 14 warning flag
Date: Sat, 23 Nov 2024 01:43:33 +0000
Message-ID: <358287.patch.30ebe557e44b@nixpkgs.nixlore.dev>
In-Reply-To: <358287@nixpkgs.nixlore.dev>
References: <358287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358287/commits/30ebe557e44b2775ab9686e70ec4583c7424f1d9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed upstream by
<https://github.com/Mbed-TLS/mbedtls/pull/8751>.
---
 pkgs/development/libraries/mbedtls/generic.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index 14545a2710fc..e87a133eb2a1 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -47,10 +47,6 @@ stdenv.mkDerivation rec {
     "-DGEN_FILES=off"
   ];
 
-  env = lib.optionalAttrs (stdenv.cc.isGNU && (lib.versionAtLeast (lib.getVersion stdenv.cc.cc) "14")) {
-    NIX_CFLAGS_COMPILE = "-Wno-error=calloc-transposed-args";
-  };
-
   doCheck = true;
 
   # Parallel checking causes test failures
