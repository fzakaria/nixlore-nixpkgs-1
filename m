From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/41] shim: support overriding security policy
Date: Mon, 11 Dec 2023 15:09:31 +0000
Message-ID: <273567.patch.b9f2c725845b@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/b9f2c725845bc284627d523b778761560dc8cdb7
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/shim/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
index 0989a37454ca..208916f01489 100644
--- a/pkgs/tools/misc/shim/default.nix
+++ b/pkgs/tools/misc/shim/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchFromGitHub, lib, elfutils, vendorCertFile ? null
+, overrideSecurityPolicy ? false
 , defaultLoader ? null }:
 
 let
@@ -24,11 +25,20 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ elfutils ];
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-I${toString elfutils.dev}/include" ];
+  env.NIX_CFLAGS_COMPILE = toString ([
+    "-I${toString elfutils.dev}/include"
+    ]
+  # Somehow the define doesn't end up in DEFINES for the scope of lib/,
+  # so security_policy.c gets built without it, and that means it
+  # compiles to nothing, so linking fails. Couldn't be bothered to
+  # debug the makefiles just now, so here's a hack.
+    ++ lib.optional overrideSecurityPolicy "-DOVERRIDE_SECURITY_POLICY"
+  );
 
   makeFlags =
     lib.optional (vendorCertFile != null) "VENDOR_CERT_FILE=${vendorCertFile}"
     ++ lib.optional (defaultLoader != null) "DEFAULT_LOADER=${defaultLoader}"
+    ++ lib.optional overrideSecurityPolicy "OVERRIDE_SECURITY_POLICY=1"
     ++ [ target ];
 
   installPhase = ''
