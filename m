From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pretix-banktool: 1.0.0 -> 1.1.0
Date: Tue, 29 Oct 2024 15:29:33 +0000
Message-ID: <352130.patch.5bc2ba5c5b56@nixpkgs.nixlore.dev>
In-Reply-To: <352130@nixpkgs.nixlore.dev>
References: <352130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352130/commits/5bc2ba5c5b56aa9a9ffc1222c909030f5d8b0238
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-banktool/compare/v1.0.0...v1.1.0
---
 pkgs/by-name/pr/pretix-banktool/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/pretix-banktool/package.nix b/pkgs/by-name/pr/pretix-banktool/package.nix
index 9628e2dbda72..fc91c12e97a7 100644
--- a/pkgs/by-name/pr/pretix-banktool/package.nix
+++ b/pkgs/by-name/pr/pretix-banktool/package.nix
@@ -2,29 +2,20 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch2,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "pretix-banktool";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-banktool";
     rev = "v${version}";
-    hash = "sha256-vYHjotx1RujPV53Ei7bXAc3kL/3cwbWQB1T3sQ15MFA=";
+    hash = "sha256-x6P+WqrOak5/gmMEmBkHrx6kPsbSOAXbKRbndFG3IJU=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # migrate to pyproject.toml, relax constraints
-      url = "https://github.com/pretix/pretix-banktool/commit/48a8125aba86d70f62c2b1f88bcf21c783402589.patch";
-      hash = "sha256-HbVzWoI5LlNyh0MZnPsLmzu7RMY8/BDfOwgDWMD+k5w=";
-    })
-  ];
-
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
