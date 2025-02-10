From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: backport reproducibility fix for man pages
Date: Mon, 10 Feb 2025 11:47:14 +0000
Message-ID: <380875.patch.688bcc7efaed@nixpkgs.nixlore.dev>
In-Reply-To: <380875@nixpkgs.nixlore.dev>
References: <380875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380875/commits/688bcc7efaed47e34c69e0727c1a3a89e817d1f7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/un/unbound/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index f96caa1428da..1ff1681ca445 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch2
 , openssl
 , nettle
 , expat
@@ -62,6 +63,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CFsd8tdFL+JbxmDZoWdStvWcs9azSaLtMG8Ih5oXE/A=";
   };
 
+  patches = [
+    # https://github.com/NLnetLabs/unbound/pull/1238
+    (fetchpatch2 {
+      name = "unbound-add-ax_build_date_epoch.patch";
+      url = "https://github.com/NLnetLabs/unbound/commit/07f2eaaac200e4b4e784a2f03b7e750b92a9abe9.diff";
+      hash = "sha256-UCTGnDG1z9TuiLm6Yr/NL5AKnyCCkL1V38HcoixyTuQ=";
+    })
+    (fetchpatch2 {
+      name = "unbound-prefer-SOURCE_DATE_EPOCH.patch";
+      url = "https://github.com/NLnetLabs/unbound/commit/1528a96f74e233d1e64be39097b0491e481f7d1d.diff";
+      hash = "sha256-JVjphkOefZouqUwx/pJP9XNrb5gNJVmP2fWAdkYdvuU=";
+    })
+  ];
+
   outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
 
   nativeBuildInputs =
