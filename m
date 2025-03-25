From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libcdio: remove darwin frameworks
Date: Tue, 25 Mar 2025 17:04:33 +0000
Message-ID: <393134.patch.8e2856faf24f@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134/commits/8e2856faf24f06673d18936cf8ceb2bb45371e45
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcdio/default.nix | 18 ++++++------------
 pkgs/top-level/all-packages.nix                |  4 +---
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
index 85a3fbbcd33a..dc8011e252f3 100644
--- a/pkgs/development/libraries/libcdio/default.nix
+++ b/pkgs/development/libraries/libcdio/default.nix
@@ -7,8 +7,6 @@
   ncurses,
   help2man,
   libiconv,
-  Carbon,
-  IOKit,
 }:
 
 stdenv.mkDerivation rec {
@@ -32,16 +30,12 @@ stdenv.mkDerivation rec {
     pkg-config
     help2man
   ];
-  buildInputs =
-    [
-      libcddb
-      libiconv
-      ncurses
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Carbon
-      IOKit
-    ];
+
+  buildInputs = [
+    libcddb
+    libiconv
+    ncurses
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1319f5d2667..f4b533419194 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9311,9 +9311,7 @@ with pkgs;
 
   libcef = callPackage ../development/libraries/libcef { };
 
-  libcdio = callPackage ../development/libraries/libcdio {
-    inherit (darwin.apple_sdk.frameworks) Carbon IOKit;
-  };
+  libcdio = callPackage ../development/libraries/libcdio { };
 
   libcdio-paranoia = callPackage ../development/libraries/libcdio-paranoia {
     inherit (darwin.apple_sdk.frameworks) DiskArbitration IOKit;
