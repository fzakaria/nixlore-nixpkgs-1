From: "pcasaretto" <paulo.casaretto@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lnav: guard gpm behind isDarwin
Date: Thu, 17 Oct 2024 13:40:54 +0000
Message-ID: <349284.patch.d76b9ce33bee@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284/commits/d76b9ce33bee8953c8f395931f78fb4f488d928d
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnav/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 98805ed8c2ba..02a118320353 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -47,15 +47,19 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     rustc
   ];
-  buildInputs = [
-    bzip2
-    ncurses
-    pcre2
-    readline
-    sqlite
-    curl
-    libarchive
-  ];
+  buildInputs =
+    [
+      bzip2
+      ncurses
+      pcre2
+      readline
+      sqlite
+      curl
+      libarchive
+    ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      gpm
+    ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     src = "${src}/src/third-party/prqlc-c";
