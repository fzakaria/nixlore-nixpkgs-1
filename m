From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] swiftpm: remove old Darwin SDK pattern detritus
Date: Fri, 03 Jan 2025 18:20:23 +0000
Message-ID: <370693.patch.793706e9e674@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/793706e9e674766afa395656dffc918bc1469501
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/default.nix    |  1 -
 .../compilers/swift/swiftpm/default.nix         | 17 +++++------------
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index 085f2750d5c8..d00ff1f4e92e 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -77,7 +77,6 @@ let
 
     swiftpm = callPackage ./swiftpm {
       inherit (darwin) DarwinTools;
-      inherit (apple_sdk.frameworks) CryptoKit LocalAuthentication;
       swift = swiftNoSwiftDriver;
     };
 
diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index cb30fa8242c7..53fd9fcb8ac9 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -19,8 +19,6 @@
   DarwinTools, # sw_vers
   cctools, # vtool
   xcbuild,
-  CryptoKit,
-  LocalAuthentication,
 }:
 
 let
@@ -412,16 +410,11 @@ stdenv.mkDerivation (
       swift
       swiftpm-bootstrap
     ];
-    buildInputs =
-      [
-        ncursesInput
-        sqlite
-        XCTest
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        CryptoKit
-        LocalAuthentication
-      ];
+    buildInputs = [
+      ncursesInput
+      sqlite
+      XCTest
+    ];
 
     configurePhase =
       generated.configure
