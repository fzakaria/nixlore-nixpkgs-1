From: "pcasaretto" <paulo.casaretto@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lnav: use apple-sdk_11
Date: Thu, 17 Oct 2024 13:40:56 +0000
Message-ID: <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284/commits/13cbe83728edbbb4d1e4361dc380c610b7a3d01e
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnav/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 2d2378e9df5b..1cbe887b1f07 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -19,6 +19,7 @@
   cargo,
   rustPlatform,
   rustc,
+  apple-sdk_11,
 }:
 
 stdenv.mkDerivation rec {
@@ -57,6 +58,9 @@ stdenv.mkDerivation rec {
       curl
       libarchive
     ]
+    ++ lib.optionals stdenv.isDarwin [
+      apple-sdk_11
+    ]
     ++ lib.optionals (!stdenv.isDarwin) [
       gpm
     ];
