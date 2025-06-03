From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xbill: fix build
Date: Tue, 03 Jun 2025 01:51:12 +0000
Message-ID: <413441.patch.27442b7f78f3@nixpkgs.nixlore.dev>
In-Reply-To: <413441@nixpkgs.nixlore.dev>
References: <413441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413441/commits/27442b7f78f3968ed2f0e0a9887e70c3c8ea70fa
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/xb/xbill/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index 031f63141907..0f3078878e8e 100644
--- a/pkgs/by-name/xb/xbill/package.nix
+++ b/pkgs/by-name/xb/xbill/package.nix
@@ -8,14 +8,17 @@
   libXpm,
   libXt,
   motif,
-  ...
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "xbill";
   version = "2.1";
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    autoreconfHook
+    copyDesktopItems
+  ];
   buildInputs = [
     libX11
     libXpm
@@ -49,6 +52,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  makeFlags = "-B";
+
   postInstall = ''
     install -Dm644 pixmaps/icon.xpm $out/share/pixmaps/xbill.xpm
   '';
