From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.brian2: 2.7.1 -> 2.8.0
Date: Fri, 27 Dec 2024 13:47:57 +0000
Message-ID: <368550.patch.c6fc755df5c4@nixpkgs.nixlore.dev>
In-Reply-To: <368550@nixpkgs.nixlore.dev>
References: <368550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368550/commits/c6fc755df5c46dd9947f3fbdd14276b05caa1e46
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brian2/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
index d9f23ec574b1..24b3bf9e6354 100644
--- a/pkgs/development/python-modules/brian2/default.nix
+++ b/pkgs/development/python-modules/brian2/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "brian2";
-  version = "2.7.1";
+  version = "2.8.0";
   pyproject = true;
 
   # https://github.com/python/cpython/issues/117692
@@ -27,14 +27,10 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mp1xo6ooYm21s6FYcegQdsHmVgH81usV9IfIM0GM7lc=";
+    hash = "sha256-1JSE58y1T0YLuFMgVv2qf7bZoLddeyoyxF2dzgsbuUg=";
   };
 
   patches = [
-    (fetchpatch {
-      url = "https://github.com/brian-team/brian2/commit/8ed663cafde42cbe2e0171cb19d2217e01676d20.patch";
-      hash = "sha256-+s5SJdJmsnee3sWhaj/jwf8RXkfMrLp0aTWF52jLdqU=";
-    })
     ./0001-remove-invalidxyz.patch # invalidxyz are reported as error so I remove it
   ];
 
