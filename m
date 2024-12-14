From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] golds: 0.7.1 -> 0.7.2
Date: Sat, 14 Dec 2024 04:36:05 +0000
Message-ID: <365107.patch.e27e6904fe8c@nixpkgs.nixlore.dev>
In-Reply-To: <365107@nixpkgs.nixlore.dev>
References: <365107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365107/commits/e27e6904fe8c0970160aaa2a02b9cfadbd43b58d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/go/golds/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/golds/package.nix b/pkgs/by-name/go/golds/package.nix
index dee5d2a7b72b..83f4aaa0ae7c 100644
--- a/pkgs/by-name/go/golds/package.nix
+++ b/pkgs/by-name/go/golds/package.nix
@@ -2,19 +2,18 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  golds, # self
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "golds";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "go101";
     repo = "golds";
     tag = "v${version}";
-    hash = "sha256-6YkyKJtSAFFYidMlZXSjNpjyIIaTlibg/QMMin/NbU0=";
+    hash = "sha256-ExvCVGWYAngasnDHVzBLeLmms4cFNcQ/KzuE4t3r36A=";
   };
 
   # nixpkgs is not using the go distpack archive and missing a VERSION file in the source
@@ -26,10 +25,9 @@ buildGoModule rec {
 
   ldflags = [ "-s" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = golds;
-    version = "v${version}";
-  };
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
 
   meta = {
     description = "Experimental Go local docs server/generator and code reader implemented with some fresh ideas";
