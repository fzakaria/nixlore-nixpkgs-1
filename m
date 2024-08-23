From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] so: use self pattern
Date: Fri, 23 Aug 2024 21:36:21 +0000
Message-ID: <336874.patch.59f7d71c0a3d@nixpkgs.nixlore.dev>
In-Reply-To: <336874@nixpkgs.nixlore.dev>
References: <336874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336874/commits/59f7d71c0a3d84f16727e317597a60304431f7e4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that we do not need to call itself as input parameter to testVersion.
---
 pkgs/by-name/so/so/package.nix | 71 ++++++++++++++++++++--------------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
index 30b769bae65f..b6796c6e9493 100644
--- a/pkgs/by-name/so/so/package.nix
+++ b/pkgs/by-name/so/so/package.nix
@@ -7,42 +7,55 @@
   pkg-config,
   rustPlatform,
   stdenv,
+  testers,
 }:
 
 let
   inherit (darwin.apple_sdk.frameworks) Security;
-  version = "0.4.9";
-in
-rustPlatform.buildRustPackage {
-  pname = "so";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "samtay";
-    repo = "so";
-    rev = "v${version}";
-    hash = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
-  };
+  self = rustPlatform.buildRustPackage {
+    pname = "so";
+    version = "0.4.9";
+
+    src = fetchFromGitHub {
+      owner = "samtay";
+      repo = "so";
+      rev = "v${self.version}";
+      hash = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
+    };
 
-  cargoHash = "sha256-hHXA/n/HQeBaD4QZ2b6Okw66poBRwNTpQWF0qBhLp/o=";
+    cargoHash = "sha256-hHXA/n/HQeBaD4QZ2b6Okw66poBRwNTpQWF0qBhLp/o=";
 
-  nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [ pkg-config ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [
-      libiconv
-      Security
-    ];
+    buildInputs =
+      [ openssl ]
+      ++ lib.optionals stdenv.isDarwin [
+        libiconv
+        Security
+      ];
 
-  strictDeps = true;
+    strictDeps = true;
 
-  meta = {
-    homepage = "https://github.com/samtay/so";
-    description = "TUI to StackExchange network";
-    changelog = "https://github.com/samtay/so/blob/main/CHANGELOG.md";
-    mainProgram = "so";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    passthru = {
+      tests = {
+        version = testers.testVersion {
+          package = self;
+          command = ''
+            export HOME=$TMP
+            so --version
+          '';
+        };
+      };
+    };
+
+    meta = {
+      homepage = "https://github.com/samtay/so";
+      description = "TUI to StackExchange network";
+      changelog = "https://github.com/samtay/so/blob/main/CHANGELOG.md";
+      mainProgram = "so";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+self
