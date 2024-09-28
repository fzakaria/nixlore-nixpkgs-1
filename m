From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pdns: make use of lib.{enable,with}Feature
Date: Sat, 28 Sep 2024 18:13:45 +0000
Message-ID: <345153.patch.233bb8b029d6@nixpkgs.nixlore.dev>
In-Reply-To: <345153@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153/commits/233bb8b029d6a498dc33b5b222ed7e9a9fe7a3c7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/pdns/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
index e7633761a5d7..6b0c9b808d9f 100644
--- a/pkgs/servers/dns/pdns/default.nix
+++ b/pkgs/servers/dns/pdns/default.nix
@@ -59,16 +59,16 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   configureFlags = [
-    "--disable-silent-rules"
-    "--enable-dns-over-tls"
-    "--enable-unit-tests"
-    "--enable-reproducible"
-    "--enable-tools"
-    "--enable-ixfrdist"
-    "--enable-systemd"
-    "--with-libsodium"
-    "--with-sqlite3"
-    "--with-libcrypto=${openssl.dev}"
+    (lib.enableFeature false "silent-rules")
+    (lib.enableFeature true "dns-over-tls")
+    (lib.enableFeature true "unit-tests")
+    (lib.enableFeature true "reproducible")
+    (lib.enableFeature true "tools")
+    (lib.enableFeature true "ixfrdist")
+    (lib.enableFeature true "systemd")
+    (lib.withFeature true "libsodium")
+    (lib.withFeature true "sqlite3")
+    (lib.withFeatureAs true "libcrypto" (lib.getDev openssl))
     "sysconfdir=/etc/pdns"
   ];
 
