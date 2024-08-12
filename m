From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: apply upstream patch to fix usage with sops-nix
Date: Mon, 12 Aug 2024 20:29:19 +0000
Message-ID: <334231.patch.90353ce2e055@nixpkgs.nixlore.dev>
In-Reply-To: <334231@nixpkgs.nixlore.dev>
References: <334231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334231/commits/90353ce2e055910cc52ae88a58f9ff53c405c695
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit applies the upstream PR
https://github.com/mealie-recipes/mealie/pull/4002, which fixes
permission errors that prevent mealie from starting when it does not
have permission to access '/run/secrets'.

When using sops-nix, this directory is created as `root:root`, preventing
the 'mealie' user from accessing it.
---
 pkgs/by-name/me/mealie/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 13d8db1e5502..7cce5d54a650 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -2,6 +2,7 @@
 , stdenv
 , callPackage
 , fetchFromGitHub
+, fetchpatch
 , makeWrapper
 , nixosTests
 , python3Packages
@@ -46,6 +47,16 @@ pythonpkgs.buildPythonApplication rec {
   inherit version src;
   pyproject = true;
 
+  patches = [
+    # Pull in https://github.com/mealie-recipes/mealie/pull/4002 manually until
+    # it lands in an upstream mealie release.
+    # See https://github.com/NixOS/nixpkgs/issues/321623.
+    ( fetchpatch {
+        url = "https://github.com/mealie-recipes/mealie/commit/65ece35966120479db903785b22e9f2645f72aa4.patch";
+        hash = "sha256-4Nc0dFJrZ7ElN9rrq+CFpayKsrRjRd24fYraUFTzcH8=";
+    })
+  ];
+
   build-system = with pythonpkgs; [ poetry-core ];
 
   nativeBuildInputs = [ makeWrapper ];
