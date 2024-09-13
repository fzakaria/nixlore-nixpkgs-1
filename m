From: "Louis Roebben" <louis.roebben@kuleuven.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: v9.18.28 -> v9.20.1
Date: Fri, 13 Sep 2024 14:12:51 +0000
Message-ID: <341592.patch.872b3acd9c3a@nixpkgs.nixlore.dev>
In-Reply-To: <341592@nixpkgs.nixlore.dev>
References: <341592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341592/commits/872b3acd9c3a05717dfef87e6c096d212218f0e4
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/bind/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index fde2c94306f2..e2377cf79b81 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -9,6 +9,7 @@
 , libtool
 , libxml2
 , openssl
+, liburcu
 , libuv
 , nghttp2
 , jemalloc
@@ -25,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bind";
-  version = "9.18.28";
+  version = "9.20.1";
 
   src = fetchurl {
     url = "https://downloads.isc.org/isc/bind9/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-58zpoWX3thnu/Egy8KjcFrAF0p44kK7WAIxQbqKGpec=";
+    hash = "sha256-/m3f90khQQ0ztitXI6wjkS6NUBOO9m16MNwsQhEprrA=";
   };
 
   outputs = [ "out" "lib" "dev" "man" "dnsutils" "host" ];
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [ perl pkg-config ];
-  buildInputs = [ libidn2 libtool libxml2 openssl libuv nghttp2 jemalloc ]
+  buildInputs = [ libidn2 libtool libxml2 openssl libuv liburcu nghttp2 jemalloc ]
     ++ lib.optional stdenv.isLinux libcap
     ++ lib.optional enableGSSAPI libkrb5
     ++ lib.optional enablePython (python3.withPackages (ps: with ps; [ ply ]))
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
       sed -i "$f" -e 's|-L${openssl.dev}|-L${lib.getLib openssl}|g'
     done
 
+    mkdir $out/etc
     cat <<EOF >$out/etc/rndc.conf
     include "/etc/bind/rndc.key";
     options {
