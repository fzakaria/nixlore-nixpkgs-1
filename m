From: "SandWood Jones" <sandwoodjones@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent-enhanced: add tracker search following the qbittorrent package, added a default trackerSearch option
Date: Thu, 12 Dec 2024 06:04:34 +0000
Message-ID: <364485.patch.197642ccc4ca@nixpkgs.nixlore.dev>
In-Reply-To: <364485@nixpkgs.nixlore.dev>
References: <364485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364485/commits/197642ccc4ca6b756bd1f8589c156628c2d48c1b
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent-enhanced/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index 7b73e1f660c9..1dc1270549e9 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -8,6 +8,9 @@
 , openssl
 , qt5
 , zlib
+
+, trackerSearch ? true
+, python3
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +37,12 @@ stdenv.mkDerivation rec {
     libtorrent-rasterbar
     qt5.qtbase
     qt5.qttools
+  ] ++ lib.optionals trackerSearch [
+    python3
+  ];
+
+  qtWrapperArgs = lib.optionals trackerSearch [
+    "--prefix PATH : ${lib.makeBinPath [ python3 ]}"
   ];
 
   meta = {
