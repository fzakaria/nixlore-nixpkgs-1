From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cargo-c: migrate to new apple-sdk pattern
Date: Thu, 28 Nov 2024 06:01:39 +0000
Message-ID: <359737.patch.0c4b4e005e22@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/0c4b4e005e22a7068502b16bf906eb44cb5dcc43
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-c/default.nix | 17 ++++-------------
 pkgs/top-level/all-packages.nix                 |  4 +---
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-c/default.nix b/pkgs/development/tools/rust/cargo-c/default.nix
index e8ab6ff42249..2e25e80fdd50 100644
--- a/pkgs/development/tools/rust/cargo-c/default.nix
+++ b/pkgs/development/tools/rust/cargo-c/default.nix
@@ -6,9 +6,6 @@
   curl,
   openssl,
   stdenv,
-  CoreFoundation,
-  libiconv,
-  Security,
   rav1e,
 }:
 
@@ -30,16 +27,10 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     (lib.getDev curl)
   ];
-  buildInputs =
-    [
-      openssl
-      curl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreFoundation
-      libiconv
-      Security
-    ];
+  buildInputs = [
+    openssl
+    curl
+  ];
 
   # Ensure that we are avoiding build of the curl vendored in curl-sys
   doInstallCheck = stdenv.hostPlatform.libc == "glibc";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 931a64856386..f5c107595d25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6562,9 +6562,7 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  cargo-c = callPackage ../development/tools/rust/cargo-c {
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
-  };
+  cargo-c = callPackage ../development/tools/rust/cargo-c { };
   cargo-clone = callPackage ../development/tools/rust/cargo-clone {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
