From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pdns: use __structuredAttrs
Date: Sat, 28 Sep 2024 18:13:46 +0000
Message-ID: <345153.patch.61f358e46a52@nixpkgs.nixlore.dev>
In-Reply-To: <345153@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153/commits/61f358e46a52b9e7c7ddd51f3336665647218b67
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/pdns/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
index 6b0c9b808d9f..4948939d9574 100644
--- a/pkgs/servers/dns/pdns/default.nix
+++ b/pkgs/servers/dns/pdns/default.nix
@@ -69,17 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature true "libsodium")
     (lib.withFeature true "sqlite3")
     (lib.withFeatureAs true "libcrypto" (lib.getDev openssl))
+    (lib.withFeatureAs true "modules" "")
+    (lib.withFeatureAs true "dynmodules" (lib.concatStringsSep " " [
+      "bind" "geoip" "gmysql" "godbc" "gpgsql" "gsqlite3" "ldap" "lmdb" "lua2" "pipe" "remote" "tinydns"
+    ]))
     "sysconfdir=/etc/pdns"
   ];
 
-  # nix destroy with-modules arguments, when using configureFlags
-  preConfigure = ''
-    configureFlagsArray+=(
-      "--with-modules="
-      "--with-dynmodules=bind geoip gmysql godbc gpgsql gsqlite3 ldap lmdb lua2 pipe remote tinydns"
-    )
-  '';
-
   # We want the various utilities to look for the powerdns config in
   # /etc/pdns, but to actually install the sample config file in
   # $out
@@ -92,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     nixos = nixosTests.powerdns;
   };
 
+  __structuredAttrs = true;
+
   meta = with lib; {
     description = "Authoritative DNS server";
     homepage = "https://www.powerdns.com";
