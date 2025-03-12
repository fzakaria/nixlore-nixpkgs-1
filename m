From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent-enhanced: add support for tracker whitelist
Date: Wed, 12 Mar 2025 09:21:09 +0000
Message-ID: <389171.patch.4e9e1f1cce5d@nixpkgs.nixlore.dev>
In-Reply-To: <389171@nixpkgs.nixlore.dev>
References: <389171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389171/commits/4e9e1f1cce5d8fa0d4955a3a850af7d9fbc8efce
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent-enhanced/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index 2f92d753bb75..ec67f61644e1 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -1,8 +1,9 @@
 {
-  lib,
+  clientWhitelist ? true,
   fetchFromGitHub,
-  qbittorrent,
   guiSupport ? true,
+  lib,
+  qbittorrent,
 }:
 
 (qbittorrent.override { inherit guiSupport; }).overrideAttrs (old: rec {
@@ -16,6 +17,13 @@
     hash = "sha256-qYGDPEg4BZZgHschgFjp23EnmaBtmM+UNoC2Lympt/g=";
   };
 
+  postUnpack = lib.optionalString clientWhitelist ''
+    #Use default qBittorrent user agent for tracker whitelist
+    substituteInPlace source/src/base/bittorrent/sessionimpl.cpp --replace-fail "qBittorrent Enhanced" "qBittorrent"
+    substituteInPlace source/src/base/net/dnsupdater.cpp --replace-fail "qBittorrent Enhanced" "qBittorrent"
+    substituteInPlace source/src/base/version.h.in --replace-fail "QBT_VERSION_BUILD 10" "QBT_VERSION_BUILD 0"
+  '';
+
   meta = old.meta // {
     description = "Unofficial enhanced version of qBittorrent, a BitTorrent client";
     homepage = "https://github.com/c0re100/qBittorrent-Enhanced-Edition";
