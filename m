From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mkDerivation: Distribute makeDerivationExtensible and if-then-else
Date: Wed, 28 May 2025 15:09:30 +0000
Message-ID: <411760.patch.3ac2a8b171b3@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760/commits/3ac2a8b171b340e5301220ec62d89209419910ed
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 5998625c7be1..5fae0012db0e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -64,10 +64,12 @@ let
   */
   mkDerivation =
     fnOrAttrs:
-    if isFunction fnOrAttrs then
-      makeDerivationExtensible fnOrAttrs
-    else
-      makeDerivationExtensible (_: fnOrAttrs);
+    makeDerivationExtensible (
+      if isFunction fnOrAttrs then
+        fnOrAttrs
+      else
+        (_: fnOrAttrs)
+    );
 
   checkMeta = import ./check-meta.nix {
     inherit lib config;
