From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix.proxy: add curl
Date: Mon, 27 Jan 2025 11:44:58 +0000
Message-ID: <377287.patch.71bee16c3088@nixpkgs.nixlore.dev>
In-Reply-To: <377287@nixpkgs.nixlore.dev>
References: <377287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377287/commits/71bee16c3088f4dcb8714c1f5d1c46493c5d0b01
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/proxy.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
index c0ac7d46628b..956563300fb3 100644
--- a/pkgs/servers/monitoring/zabbix/proxy.nix
+++ b/pkgs/servers/monitoring/zabbix/proxy.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  curl,
   libevent,
   libiconv,
   openssl,
@@ -44,6 +45,7 @@ import ./versions.nix (
     nativeBuildInputs = [ pkg-config ];
     buildInputs =
       [
+        curl
         libevent
         libiconv
         openssl
@@ -62,6 +64,7 @@ import ./versions.nix (
         "--enable-ipv6"
         "--enable-proxy"
         "--with-iconv"
+        "--with-libcurl"
         "--with-libevent"
         "--with-libpcre"
         "--with-openssl=${openssl.dev}"
