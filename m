From: "Patrick Widmer" <patrick.widmer@ergon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] protoc-gen-grpc-java-bin: darwin support
Date: Mon, 17 Feb 2025 17:08:28 +0000
Message-ID: <382872.patch.0f8a71eb0cb9@nixpkgs.nixlore.dev>
In-Reply-To: <382872@nixpkgs.nixlore.dev>
References: <382872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382872/commits/0f8a71eb0cb9d3b77e4930e8460814ebee7095c6
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix | 12 ++++++------
 pkgs/by-name/pr/protoc-gen-grpc-java-bin/update.sh   |  8 ++++++++
 pkgs/by-name/pr/protoc-gen-grpc-java-bin/urls.nix    |  8 ++++++++
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix
index 2b6446e1218d..b0f93dcb505b 100644
--- a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix
@@ -1,15 +1,16 @@
 {
   autoPatchelfHook,
   fetchurl,
+  fixDarwinDylibNames,
   lib,
   stdenv,
 }:
 
 let
-  inherit (lib) licenses platforms;
+  inherit (lib) licenses;
   inherit (lib.maintainers) patwid;
   inherit (lib.sourceTypes) binaryNativeCode;
-  inherit (stdenv.hostPlatform) system;
+  inherit (stdenv.hostPlatform) system isLinux isDarwin;
 
   version = "1.70.0";
   mainProgram = "protoc-gen-grpc-java";
@@ -22,9 +23,9 @@ stdenv.mkDerivation {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
+  nativeBuildInputs =
+    lib.optional isLinux autoPatchelfHook
+    ++ lib.optional isDarwin fixDarwinDylibNames;
 
   buildInputs = [
     stdenv.cc.cc.lib
@@ -42,7 +43,6 @@ stdenv.mkDerivation {
     description = "Protobuf plugin for generating Java code";
     homepage = "https://github.com/grpc/grpc-java/blob/master/compiler";
     license = licenses.asl20;
-    platforms = platforms.linux;
     sourceProvenance = [ binaryNativeCode ];
     inherit mainProgram;
     maintainers = [ patwid ];
diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/update.sh b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/update.sh
index 028d46dc0cad..f878dc8217d6 100755
--- a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/update.sh
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/update.sh
@@ -33,5 +33,13 @@ echo "  aarch64-linux = {"
 echo "    url = \"$(url linux-aarch_64)\";"
 echo "    hash = \"$(checksum linux-aarch_64)\";"
 echo "  };"
+echo "  x86_64-darwin = {"
+echo "    url = \"$(url osx-x86_64)\";"
+echo "    hash = \"$(checksum osx-x86_64)\";"
+echo "  };"
+echo "  aarch64-darwin = {"
+echo "    url = \"$(url osx-aarch_64)\";"
+echo "    hash = \"$(checksum osx-aarch_64)\";"
+echo "  };"
 echo "}"
 } > urls.nix
diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/urls.nix b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/urls.nix
index 5cc12816f01f..8b092fec7ccb 100644
--- a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/urls.nix
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/urls.nix
@@ -9,4 +9,12 @@
     url = "https://repo1.maven.org/maven2/io/grpc/protoc-gen-grpc-java/1.70.0/protoc-gen-grpc-java-1.70.0-linux-aarch_64.exe";
     hash = "sha256-NjP0iznsJAtpIFxjCpt9o+Jt/knxI3MGIAhAStGCPLw=";
   };
+  x86_64-darwin = {
+    url = "https://repo1.maven.org/maven2/io/grpc/protoc-gen-grpc-java/1.70.0/protoc-gen-grpc-java-1.70.0-osx-x86_64.exe";
+    hash = "sha256-awnDUKFhSWvhDX9w9VssmAKnA65HPPDawKxPF7lH+G8=";
+  };
+  aarch64-darwin = {
+    url = "https://repo1.maven.org/maven2/io/grpc/protoc-gen-grpc-java/1.70.0/protoc-gen-grpc-java-1.70.0-osx-aarch_64.exe";
+    hash = "sha256-awnDUKFhSWvhDX9w9VssmAKnA65HPPDawKxPF7lH+G8=";
+  };
 }
