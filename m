From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] golangci-lint-langserver: 0.0.9 -> 0.0.10
Date: Mon, 24 Mar 2025 14:26:22 +0000
Message-ID: <392722.patch.d6b7bf3c6dc8@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/d6b7bf3c6dc862cc7b862e23772b94e751149588
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nametake/golangci-lint-langserver/releases/tag/v0.0.10
(cherry picked from commit 97cf39c20fc8d46c713e737cdae0a16fecb53aed)
---
 .../go/golangci-lint-langserver/package.nix   | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint-langserver/package.nix b/pkgs/by-name/go/golangci-lint-langserver/package.nix
index 515ed00b4eec..6e9c47172656 100644
--- a/pkgs/by-name/go/golangci-lint-langserver/package.nix
+++ b/pkgs/by-name/go/golangci-lint-langserver/package.nix
@@ -1,29 +1,36 @@
 {
   lib,
   buildGoModule,
+  golangci-lint,
+  writableTmpDirAsHomeHook,
   fetchFromGitHub,
 }:
 
 buildGoModule rec {
   pname = "golangci-lint-langserver";
-  version = "0.0.9";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
     owner = "nametake";
     repo = "golangci-lint-langserver";
-    rev = "v${version}";
-    sha256 = "sha256-jNRDqg2a5dXo7QI4CBRw0MLwhfpdGuhygpMoSKNcgC0=";
+    tag = "v${version}";
+    hash = "sha256-wNofr/s8K+vbvNZWrQ97g2V0fNAS2P/Zf7tsOmly+gc=";
   };
 
-  vendorHash = "sha256-tAcl6P+cgqFX1eMYdS8vnfdNyb+1QNWwWdJsQU6Fpgg=";
+  vendorHash = "sha256-SsGw26y/ZIBFp9dBk55ebQgJiLWOFRNe21h6huYE84I=";
 
   subPackages = [ "." ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    golangci-lint
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
     description = "Language server for golangci-lint";
     homepage = "https://github.com/nametake/golangci-lint-langserver";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kirillrdy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kirillrdy ];
     mainProgram = "golangci-lint-langserver";
   };
 }
