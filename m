From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.wcwidth: @bryango in maintainers
Date: Wed, 28 Feb 2024 06:06:38 +0000
Message-ID: <292007.patch.5ebb67ecc9c2@nixpkgs.nixlore.dev>
In-Reply-To: <292007@nixpkgs.nixlore.dev>
References: <292007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292007/commits/5ebb67ecc9c23648876c092224ea2f4702730bdc
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself in maintainers, and make sure that python3 maintainers is
_not_ pinged for python2 issues.
---
 pkgs/development/python2-modules/wcwidth/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python2-modules/wcwidth/default.nix b/pkgs/development/python2-modules/wcwidth/default.nix
index 87d3f3848da1..eccaadf66c54 100644
--- a/pkgs/development/python2-modules/wcwidth/default.nix
+++ b/pkgs/development/python2-modules/wcwidth/default.nix
@@ -1,5 +1,6 @@
 { backports-functools-lru-cache
 , wcwidth
+, lib
 }:
 
 wcwidth.overridePythonAttrs(oldAttrs: {
@@ -14,4 +15,10 @@ wcwidth.overridePythonAttrs(oldAttrs: {
       https://github.com/jquast/wcwidth/pull/117#issuecomment-1946609638
   */
   disabled = false;
+
+  meta = oldAttrs.meta // {
+    /** maintainers overridden here for python2; this makes sure that python3
+        maintainers are not blamed for the breakage here. */
+    maintainers = with lib.maintainers; [ bryango ];
+  };
 })
