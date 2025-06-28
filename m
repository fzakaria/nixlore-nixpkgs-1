From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: add writeGo[Bin]
Date: Sat, 28 Jun 2025 06:47:21 +0000
Message-ID: <420707.patch.2f46794c639b@nixpkgs.nixlore.dev>
In-Reply-To: <420707@nixpkgs.nixlore.dev>
References: <420707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420707/commits/2f46794c639b4d7851da807ea41957c0bf0e86ac
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 19 +++++++++++++
 pkgs/build-support/writers/test.nix    | 39 ++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index eabffa1117cb..e12b7246b383 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1019,6 +1019,25 @@ rec {
 
   writeLuaBin = name: writeLua "/bin/${name}";
 
+  writeGo =
+    name:
+    {
+      makeWrapperArgs ? [ ],
+      go ? pkgs.go,
+      goArgs ? [ ],
+      strip ? true,
+    }:
+    makeBinWriter {
+      compileScript = ''
+        cp "$contentPath" tmp.go
+        export HOME=$NIX_BUILD_TOP/.home
+        ${go}/bin/go build ${lib.escapeShellArgs goArgs} -o "$out" tmp.go
+      '';
+      inherit makeWrapperArgs strip;
+    } name;
+
+  writeGoBin = name: writeGo "/bin/${name}";
+
   writeRust =
     name:
     {
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index e39681865ab2..daa47d2b25d1 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -45,6 +45,8 @@ let
     writePython3
     writePython3Bin
     writeRuby
+    writeGo
+    writeGoBin
     writeRust
     writeRustBin
     writeText
@@ -119,6 +121,18 @@ recurseIntoAttrs {
       ''
     );
 
+    go = expectSuccessBin (
+      writeGoBin "test-writers-go-bin" { } ''
+        package main
+
+        import "fmt"
+
+        func main() {
+            fmt.Println("success")
+        }
+      ''
+    );
+
     rust = expectSuccessBin (
       writeRustBin "test-writers-rust-bin" { } ''
         fn main(){
@@ -578,6 +592,31 @@ recurseIntoAttrs {
         ''
     );
 
+    go = expectSuccess (
+      writeGo "test-writers-wrapping-go"
+        {
+          makeWrapperArgs = [
+            "--set"
+            "ThaigerSprint"
+            "Thailand"
+          ];
+        }
+        ''
+          package main
+
+          import (
+            "fmt"
+            "os"
+          )
+
+          func main() {
+            if os.Getenv("ThaigerSprint") == "Thailand" {
+              fmt.Println("success")
+            }
+          }
+        ''
+    );
+
     rust = expectSuccess (
       writeRust "test-writers-wrapping-rust"
         {
