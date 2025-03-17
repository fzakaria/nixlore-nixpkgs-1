From: =?utf-8?q?VESSE_L=C3=A9o?= <leovesse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/fa/fancy-cat/package.nix
Date: Mon, 17 Mar 2025 20:46:13 +0000
Message-ID: <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
In-Reply-To: <390759@nixpkgs.nixlore.dev>
References: <390759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390759/commits/b8bb358026f60f5175c6d48c5189dd25517518f1
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arthur <150680976+arthsmn@users.noreply.github.com>
---
 pkgs/by-name/fa/fancy-cat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
index 8757b21d0e9b..fe02dca67c4e 100644
--- a/pkgs/by-name/fa/fancy-cat/package.nix
+++ b/pkgs/by-name/fa/fancy-cat/package.nix
@@ -14,14 +14,14 @@
   stdenv,
   zig,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fancy-cat";
   version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "freref";
     repo = "fancy-cat";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ziHtPfK9GOxKF800kk+kh12Fwh91xbjDYx9wv2pLZWI=";
   };
 
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     mainProgram = "fancy-cat";
     inherit (zig.meta) platforms;
   };
-}
+})
