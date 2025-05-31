From: "Darragh Elliott" <me@delliott.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokapi: 1.9.6 -> 2.0.0 Drop unneeded patches, and add new build steps
Date: Sat, 31 May 2025 13:38:12 +0000
Message-ID: <412670.patch.20f73ae6571b@nixpkgs.nixlore.dev>
In-Reply-To: <412670@nixpkgs.nixlore.dev>
References: <412670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412670/commits/20f73ae6571b393a4689a64bf2bdb5ba43cb1427
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokapi/go-1.24.patch | 13 -------------
 pkgs/by-name/go/gokapi/package.nix   | 21 ++++++++++++---------
 2 files changed, 12 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/go/gokapi/go-1.24.patch

diff --git a/pkgs/by-name/go/gokapi/go-1.24.patch b/pkgs/by-name/go/gokapi/go-1.24.patch
deleted file mode 100644
index 02df74a7fe63..000000000000
--- a/pkgs/by-name/go/gokapi/go-1.24.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/go-generate/copyStaticFiles.go b/build/go-generate/copyStaticFiles.go
-index 9f8a049..de21bdd 100644
---- a/build/go-generate/copyStaticFiles.go
-+++ b/build/go-generate/copyStaticFiles.go
-@@ -10,7 +10,7 @@ import (
- )
- 
- func main() {
--	copyFile(build.Default.GOROOT+"/misc/wasm/wasm_exec.js", "../../internal/webserver/web/static/js/wasm_exec.js")
-+	copyFile(build.Default.GOROOT+"/lib/wasm/wasm_exec.js", "../../internal/webserver/web/static/js/wasm_exec.js")
- 	copyFile("../../go.mod", "../../build/go.mod")
- 	copyFile("../../openapi.json", "../../internal/webserver/web/static/apidocumentation/openapi.json")
- }
diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index aa92501900fb..cca70f9f1748 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -9,30 +9,33 @@
 
 buildGoModule rec {
   pname = "gokapi";
-  version = "1.9.6";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "Forceu";
     repo = "Gokapi";
     tag = "v${version}";
-    hash = "sha256-RDEvKh3tUun7wt1nhtCim95wEN9V9RlztZ9zcw9nS1o=";
+    hash = "sha256-YhUHi1tR2bCFskBbAlFekuFzfZ2ER9G+TNCcfh5loS4=";
   };
 
-  vendorHash = "sha256-9GRAlgng+yq7q0VQz374jIOCjeDIIDD631BglM/FsQQ=";
+  vendorHash = "sha256-GeS+lfFw7jUuXX1qQPiu9eKjz6nswpRtbZXjqu4DnHg=";
 
-  patches = [
-    ./go-1.24.patch
-  ];
+  patches = [ ];
 
   # This is the go generate is ran in the upstream builder, but we have to run the components separately for things to work.
   preBuild = ''
+    # Some steps expect GOROOT to be set.
+    export GOROOT="$(go env GOROOT)"
+    # Go generate runs from this working dir upstream
     cd ./cmd/gokapi/
     go run ../../build/go-generate/updateVersionNumbers.go
-    # Tries to download "golang.org/x/exp/slices"
+    # Tries to download "golang.org/x/exp/slices", and fails
     # go run ../../build/go-generate/updateProtectedUrls.go
     go run ../../build/go-generate/buildWasm.go
-    # Must be specify go root to import wasm_exec.js
-    GOROOT="$(go env GOROOT)" go run "../../build/go-generate/copyStaticFiles.go"
+    go run ../../build/go-generate/copyStaticFiles.go
+    # Attempts to download program to minify content, and fails
+    # go run ../../build/go-generate/minifyStaticContent.go
+    go run ../../build/go-generate/updateApiRouting.go
     cd ../..
   '';
 
