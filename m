From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] make-derivation.nix: Float out constant removedOrReplacedAttrs
Date: Mon, 11 Mar 2024 20:11:27 +0000
Message-ID: <295105.patch.37f76fd4c3b2@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/37f76fd4c3b23b324ab7ea06ef3b747338d2080f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8db0e1420e22..d3638ad942c4 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -130,6 +130,15 @@ let
     "zerocallusedregs"
   ];
 
+  removedOrReplacedAttrs = [
+    "checkInputs" "installCheckInputs"
+    "nativeCheckInputs" "nativeInstallCheckInputs"
+    "__contentAddressed"
+    "__darwinAllowLocalNetworking"
+    "__impureHostDeps" "__propagatedImpureHostDeps"
+    "sandboxProfile" "propagatedSandboxProfile"
+  ];
+
   # Subset of argument, matching mkDerivation below
   makeDerivationArgument = attrs@{
     separateDebugInfo ? false,
@@ -291,14 +300,7 @@ let
 
       dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || !stdenv.hasCC;
     in
-    (removeAttrs attrs
-      [
-       "checkInputs" "installCheckInputs"
-       "nativeCheckInputs" "nativeInstallCheckInputs"
-       "__contentAddressed"
-       "__darwinAllowLocalNetworking"
-       "__impureHostDeps" "__propagatedImpureHostDeps"
-       "sandboxProfile" "propagatedSandboxProfile"])
+    (removeAttrs attrs removedOrReplacedAttrs)
     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       name =
         let
