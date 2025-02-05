From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pythran: 0.16.1 -> 0.17.0
Date: Wed, 05 Feb 2025 09:33:22 +0000
Message-ID: <379551.patch.e958740516db@nixpkgs.nixlore.dev>
In-Reply-To: <379551@nixpkgs.nixlore.dev>
References: <379551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379551/commits/e958740516dbe011823a861a62b16ff6afcf5e22
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/serge-sans-paille/pythran/compare/refs/tags/0.16.1...0.17.0

Changelog: https://github.com/serge-sans-paille/pythran/blob/refs/tags/0.17.0/Changelog
---
 pkgs/development/python-modules/pythran/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index 711c160d1195..c8873f5d3eed 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -25,22 +25,17 @@ let
 in
 buildPythonPackage rec {
   pname = "pythran";
-  version = "0.16.1";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "pythran";
     tag = version;
-    hash = "sha256-wiQmShniYZmB8hk/MC5FWFf1s5vqEHiYBkXTo4OeZ+E=";
+    hash = "sha256-JG1FH2UAekFF9Vv7wCn/L7gJlVKv5AxqgGrj8pejqeY=";
   };
 
   patches = [
-    (fetchpatch2 {
-      name = "bump-gast-to-0.6.0.patch";
-      url = "https://github.com/serge-sans-paille/pythran/commit/840a0e706ec39963aec6bcd1f118bf33177c20b4.patch";
-      hash = "sha256-FHGXWuAX/Nmn6uEfQgAXfUxIdApDwSfHHtOStxyme/0=";
-    })
     # Hardcode path to mp library
     (substituteAll {
       src = ./0001-hardcode-path-to-libgomp.patch;
