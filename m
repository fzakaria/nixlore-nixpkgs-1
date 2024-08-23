From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] so: migrate to by-name
Date: Fri, 23 Aug 2024 21:36:18 +0000
Message-ID: <336874.patch.d17985f4e8ac@nixpkgs.nixlore.dev>
In-Reply-To: <336874@nixpkgs.nixlore.dev>
References: <336874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336874/commits/d17985f4e8acae94eb78435b43a877db65fa0247
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/so/package.nix        | 31 +++++++++++++++++++++++++++
 pkgs/development/tools/so/default.nix | 28 ------------------------
 pkgs/top-level/all-packages.nix       |  4 ----
 3 files changed, 31 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/so/so/package.nix
 delete mode 100644 pkgs/development/tools/so/default.nix

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
new file mode 100644
index 000000000000..1cdc4dc6efa9
--- /dev/null
+++ b/pkgs/by-name/so/so/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, libiconv, darwin }:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "so";
+  version = "0.4.9";
+
+  src = fetchFromGitHub {
+    owner = "samtay";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
+  };
+
+  cargoHash = "sha256-hHXA/n/HQeBaD4QZ2b6Okw66poBRwNTpQWF0qBhLp/o=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
+    libiconv Security
+  ];
+
+  meta = with lib; {
+    description = "TUI interface to the StackExchange network";
+    mainProgram = "so";
+    homepage = "https://github.com/samtay/so";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/development/tools/so/default.nix b/pkgs/development/tools/so/default.nix
deleted file mode 100644
index 30563875a22c..000000000000
--- a/pkgs/development/tools/so/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, libiconv, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "so";
-  version = "0.4.9";
-
-  src = fetchFromGitHub {
-    owner = "samtay";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
-  };
-
-  cargoHash = "sha256-hHXA/n/HQeBaD4QZ2b6Okw66poBRwNTpQWF0qBhLp/o=";
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
-    libiconv Security
-  ];
-
-  meta = with lib; {
-    description = "TUI interface to the StackExchange network";
-    mainProgram = "so";
-    homepage = "https://github.com/samtay/so";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mredaelli ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 851354af31df..0d1461909ef6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12678,10 +12678,6 @@ with pkgs;
 
   snort = callPackage ../applications/networking/ids/snort { };
 
-  so = callPackage ../development/tools/so {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   soapui = callPackage ../applications/networking/soapui {
     jdk = if stdenv.isDarwin
       then (jdk11.override { enableJavaFX = true; })
