From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] make-derivation.nix: Float out knownHardeningFlags
Date: Mon, 11 Mar 2024 20:11:26 +0000
Message-ID: <295105.patch.00db4509b853@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/00db4509b8537ed365a0650ae093c0205fe505b9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 27 +++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index be9644e96687..8db0e1420e22 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -116,6 +116,20 @@ let
     then builtins.unsafeDiscardStringContext drv.outPath
     else drv;
 
+  knownHardeningFlags = [
+    "bindnow"
+    "format"
+    "fortify"
+    "fortify3"
+    "pic"
+    "pie"
+    "relro"
+    "stackprotector"
+    "strictoverflow"
+    "trivialautovarinit"
+    "zerocallusedregs"
+  ];
+
   # Subset of argument, matching mkDerivation below
   makeDerivationArgument = attrs@{
     separateDebugInfo ? false,
@@ -203,19 +217,6 @@ let
         # disabling fortify implies fortify3 should also be disabled
         then unique (hardeningDisable ++ [ "fortify3" ])
         else hardeningDisable;
-      knownHardeningFlags = [
-        "bindnow"
-        "format"
-        "fortify"
-        "fortify3"
-        "pic"
-        "pie"
-        "relro"
-        "stackprotector"
-        "strictoverflow"
-        "trivialautovarinit"
-        "zerocallusedregs"
-      ];
       defaultHardeningFlags =
         (if stdenv.hasCC then stdenv.cc else {}).defaultHardeningFlags or
           # fallback safe-ish set of flags
