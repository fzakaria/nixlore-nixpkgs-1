From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unbound: add updateScript
Date: Fri, 25 Apr 2025 21:18:59 +0000
Message-ID: <401888.patch.96fa7dae4d36@nixpkgs.nixlore.dev>
In-Reply-To: <401888@nixpkgs.nixlore.dev>
References: <401888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401888/commits/96fa7dae4d3603d94a5a350913dc00f4f7599ad8
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/un/unbound/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 2eed024d722e..f7ded6e19128 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -48,6 +48,8 @@
   withMakeWrapper ? !stdenv.hostPlatform.isMinGW,
   libnghttp2,
 
+  # for passthru.updateScript
+  nix-update-script,
   # for passthru.tests
   gnutls,
 }:
@@ -203,10 +205,17 @@ stdenv.mkDerivation (finalAttrs: {
       ) " --replace '-L${pkg.dev}/lib' '-L${pkg.out}/lib' --replace '-R${pkg.dev}/lib' '-R${pkg.out}/lib'"
     ) (builtins.filter (p: p != null) finalAttrs.buildInputs);
 
-  passthru.tests = {
-    inherit gnutls;
-    nixos-test = nixosTests.unbound;
-    nixos-test-exporter = nixosTests.prometheus-exporters.unbound;
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=release-(.+)"
+      ];
+    };
+    tests = {
+      inherit gnutls;
+      nixos-test = nixosTests.unbound;
+      nixos-test-exporter = nixosTests.prometheus-exporters.unbound;
+    };
   };
 
   meta = with lib; {
