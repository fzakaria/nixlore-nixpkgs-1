From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mk-python-derivation: avoid conversion of disabledTestPaths list to string
Date: Mon, 27 Jan 2025 09:59:36 +0000
Message-ID: <377266.patch.634cb01fc2ab@nixpkgs.nixlore.dev>
In-Reply-To: <377266@nixpkgs.nixlore.dev>
References: <377266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377266/commits/634cb01fc2abbc6ce4076ce08b079fe783bcf0b7
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid confusing conversion of `disabledTestPaths` from list to string,
which was caused by usage of `escapeShellArgs`.
---
 .../interpreters/python/mk-python-derivation.nix           | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 24791a6c41ea..efb41b190fad 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -42,7 +42,6 @@ let
     optionals
     optionalAttrs
     hasSuffix
-    escapeShellArgs
     extendDerivation
     head
     splitString
@@ -433,12 +432,10 @@ let
         installCheckPhase = attrs.checkPhase;
       }
       // optionalAttrs (attrs.doCheck or true) (
-        optionalAttrs (disabledTestPaths != [ ]) {
-          disabledTestPaths = escapeShellArgs disabledTestPaths;
+        optionalAttrs (attrs ? disabledTestPaths) {
+          disabledTestPaths = attrs.disabledTestPaths;
         }
         // optionalAttrs (attrs ? disabledTests) {
-          # `escapeShellArgs` should be used as well as `disabledTestPaths`,
-          # but some packages rely on existing raw strings.
           disabledTests = attrs.disabledTests;
         }
         // optionalAttrs (attrs ? pytestFlagsArray) {
