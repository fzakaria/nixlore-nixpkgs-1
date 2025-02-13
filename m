From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ldid: use new apple sdk pattern
Date: Thu, 13 Feb 2025 13:20:32 +0000
Message-ID: <381751.patch.75c99c03db5f@nixpkgs.nixlore.dev>
In-Reply-To: <381751@nixpkgs.nixlore.dev>
References: <381751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381751/commits/75c99c03db5f15676068bf60e7e62835b95b48d7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldid/package.nix | 33 ++++++++++----------------------
 pkgs/top-level/all-packages.nix  |  4 ----
 2 files changed, 10 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ld/ldid/package.nix b/pkgs/by-name/ld/ldid/package.nix
index c0c2645ab094..43b34a567543 100644
--- a/pkgs/by-name/ld/ldid/package.nix
+++ b/pkgs/by-name/ld/ldid/package.nix
@@ -5,8 +5,6 @@
   libplist,
   libxml2,
   openssl,
-  CoreFoundation,
-  Security,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,33 +19,22 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  buildInputs =
-    [
-      libplist
-      libxml2
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreFoundation
-      Security
-    ];
+  buildInputs = [
+    libplist
+    libxml2
+    openssl
+  ];
 
-  NIX_LDFLAGS =
-    [
-      "-lcrypto"
-      "-lplist-2.0"
-      "-lxml2"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-framework CoreFoundation"
-      "-framework Security"
-    ];
+  env.NIX_LDFLAGS = toString ([
+    "-lcrypto"
+    "-lplist-2.0"
+  ]);
 
   buildPhase = ''
     runHook preBuild
 
     cc -c -o lookup2.o lookup2.c -I.
-    c++ -std=c++11 -o ldid lookup2.o ldid.cpp -I. ${toString NIX_LDFLAGS}
+    c++ -std=c++11 -o ldid lookup2.o ldid.cpp -I.
 
     runHook postBuild
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1afbcacb55f0..925c68f77eff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18290,10 +18290,6 @@ with pkgs;
     wlroots = wlroots_0_17;
   };
 
-  ldid = callPackage ../by-name/ld/ldid/package.nix {
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
-  };
-
   zrythm = callPackage ../applications/audio/zrythm {
     inherit (plasma5Packages) breeze-icons;
   };
