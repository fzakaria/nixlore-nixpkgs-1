From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nginx: make geoip optional
Date: Thu, 23 May 2024 01:06:38 +0000
Message-ID: <313844.patch.e3e087e9ead7@nixpkgs.nixlore.dev>
In-Reply-To: <313844@nixpkgs.nixlore.dev>
References: <313844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313844/commits/e3e087e9ead7aa8892f38a5fa7443cbc9a0f5cbd
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 11171a331ba9..bc97c4972be7 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -4,6 +4,7 @@ outer@{ lib, stdenv, fetchurl, fetchpatch, openssl, zlib, pcre, libxml2, libxslt
 , nixosTests
 , installShellFiles, substituteAll, removeReferencesTo, gd, geoip, perl
 , withDebug ? false
+, withGeoIP ? false
 , withImageFilter ? false
 , withKTLS ? true
 , withStream ? true
@@ -65,9 +66,10 @@ stdenv.mkDerivation {
     removeReferencesTo
   ] ++ nativeBuildInputs;
 
-  buildInputs = [ openssl zlib pcre libxml2 libxslt geoip perl ]
+  buildInputs = [ openssl zlib pcre libxml2 libxslt perl ]
     ++ buildInputs
     ++ mapModules "inputs"
+    ++ lib.optional withGeoIP geoip
     ++ lib.optional withImageFilter gd;
 
   configureFlags = [
@@ -116,8 +118,7 @@ stdenv.mkDerivation {
     "--with-perl_modules_path=lib/perl5"
   ] ++ lib.optional withImageFilter "--with-http_image_filter_module"
     ++ lib.optional withSlice "--with-http_slice_module"
-    ++ lib.optional (geoip != null) "--with-http_geoip_module"
-    ++ lib.optional (withStream && geoip != null) "--with-stream_geoip_module"
+    ++ lib.optionals withGeoIP ([ "--with-http_geoip_module" ] ++ lib.optional withStream "--with-stream_geoip_module")
     ++ lib.optional (with stdenv.hostPlatform; isLinux || isFreeBSD) "--with-file-aio"
     ++ configureFlags
     ++ map (mod: "--add-module=${mod.src}") modules;
