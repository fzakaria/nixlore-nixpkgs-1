From: "Mathias Sven" <mathiassven2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lua-resty-openssl: add tests
Date: Wed, 15 May 2024 12:47:05 +0000
Message-ID: <311938.patch.1e3862728f4b@nixpkgs.nixlore.dev>
In-Reply-To: <311938@nixpkgs.nixlore.dev>
References: <311938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311938/commits/1e3862728f4baf9db4fd6f4ddaeda3c535afb121
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index b4b2bfe4af6a..59be282b9971 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -38,6 +38,7 @@
 , mpfr
 , neovim-unwrapped
 , openldap
+, openresty
 , openssl
 , pcre
 , pkg-config
@@ -53,6 +54,13 @@
 , yajl
 , zlib
 , zziplib
+
+, perl
+, perlPackages
+, runCommand
+, makeWrapper
+, bash
+, cacert
 }:
 
 final: prev:
@@ -432,6 +440,21 @@ in
     '';
   });
 
+  lua-resty-openssl = prev.lua-resty-openssl.overrideAttrs (oa: {
+    doCheck = true;
+    nativeCheckInputs = let
+      checksNginx = runCommand "checks-nginx-resty-openssl" { nativeBuildInputs = [ makeWrapper ]; } ''
+        makeWrapper ${openresty}/bin/nginx $out/bin/nginx \
+          --add-flags "-e /dev/null -g 'env PATH=${lib.makeBinPath [ openssl bash ]};'"
+      '';
+    in [ perl perlPackages.TestNginx checksNginx openssl ];
+    checkPhase = ''
+      sed -i '/=== TEST 7/a --- SKIP' t/openssl/x509/store.t  # Test fails
+      rm t/openssl/x509/store.t  # Expired fixture, fixed in 9ac51f3
+      prove -r t
+    '';
+  });
+
   lua-yajl =  prev.lua-yajl.overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
       yajl
