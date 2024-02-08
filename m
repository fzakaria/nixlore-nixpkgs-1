From: "Kenny Strawn" <Kenny.Strawn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Ensure nixpkgs are properly imported
Date: Thu, 08 Feb 2024 19:17:38 +0000
Message-ID: <287296.patch.ad52b79e8115@nixpkgs.nixlore.dev>
In-Reply-To: <287296@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296/commits/ad52b79e8115a25fd371bc0bd75dcfc8955021fc
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nmap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index eeaf1d46bbaa..b5a60e752dea 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, libpcap, pkg-config, openssl, lua5_4
 , pcre, libssh2
 , withLua ? true
+, pkgs ? import <nixpkgs>
 }:
 
 stdenv.mkDerivation rec {
