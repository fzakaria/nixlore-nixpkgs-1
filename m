From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird-lg: disable frontend checks on darwin
Date: Sun, 18 May 2025 13:21:58 +0000
Message-ID: <408384.patch.dda7ef90729c@nixpkgs.nixlore.dev>
In-Reply-To: <408384@nixpkgs.nixlore.dev>
References: <408384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408384/commits/dda7ef90729c4bf46bf0a1b7d897854878a6c605
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the checks of bird-lg-frontend on darwin as this tries to
create a localhost proxy which is forbidden by the nix build
mechanism.

The produced error on aarch64-darwin is:
```
--- FAIL: TestWhoisConnectionError (0.00s)
    whois_test.go:94: Whois AS6939 without server produced output, got dial tcp 127.0.0.1:0: connect: can't assign requested address
```
---
 pkgs/by-name/bi/bird-lg/package.nix | 59 +++++++++++++++--------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/bi/bird-lg/package.nix b/pkgs/by-name/bi/bird-lg/package.nix
index 8bb1180a8fa2..3adbad03ac93 100644
--- a/pkgs/by-name/bi/bird-lg/package.nix
+++ b/pkgs/by-name/bi/bird-lg/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   lib,
@@ -6,42 +7,44 @@
 }:
 let
   generic =
-    { modRoot, vendorHash }:
-    buildGoModule rec {
-      pname = "bird-lg-${modRoot}";
-      version = "1.3.8";
+    { modRoot, vendorHash, ... }@attrs:
+    buildGoModule (
+      rec {
+        pname = "bird-lg-${modRoot}";
+        version = "1.3.8";
 
-      src = fetchFromGitHub {
-        owner = "xddxdd";
-        repo = "bird-lg-go";
-        rev = "v${version}";
-        hash = "sha256-j81cfHqXNsTM93ofxXz+smkjN8OdJXxtm9z5LdzC+r8=";
-      };
+        src = fetchFromGitHub {
+          owner = "xddxdd";
+          repo = "bird-lg-go";
+          rev = "v${version}";
+          hash = "sha256-j81cfHqXNsTM93ofxXz+smkjN8OdJXxtm9z5LdzC+r8=";
+        };
 
-      doDist = false;
+        doDist = false;
 
-      ldflags = [
-        "-s"
-        "-w"
-      ];
-
-      inherit modRoot vendorHash;
-
-      meta = with lib; {
-        description = "Bird Looking Glass";
-        homepage = "https://github.com/xddxdd/bird-lg-go";
-        changelog = "https://github.com/xddxdd/bird-lg-go/releases/tag/v${version}";
-        license = licenses.gpl3Plus;
-        maintainers = with maintainers; [
-          tchekda
-          e1mo
+        ldflags = [
+          "-s"
+          "-w"
         ];
-      };
-    };
+
+        meta = with lib; {
+          description = "Bird Looking Glass";
+          homepage = "https://github.com/xddxdd/bird-lg-go";
+          changelog = "https://github.com/xddxdd/bird-lg-go/releases/tag/v${version}";
+          license = licenses.gpl3Plus;
+          maintainers = with maintainers; [
+            tchekda
+            e1mo
+          ];
+        };
+      }
+      // attrs
+    );
 
   bird-lg-frontend = generic {
     modRoot = "frontend";
     vendorHash = "sha256-luJuIZ0xN8mdtWwTlfEDnAwMgt+Tzxlk2ZIDPIwHpcY=";
+    doCheck = !stdenv.isDarwin;
   };
 
   bird-lg-proxy = generic {
