From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 0-unstable-2024-07-08 -> 0-unstable-2024-09-16
Date: Mon, 16 Sep 2024 13:23:42 +0000
Message-ID: <342305.patch.e60dfa04148a@nixpkgs.nixlore.dev>
In-Reply-To: <342305@nixpkgs.nixlore.dev>
References: <342305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342305/commits/e60dfa04148a5d5a5fcc93c3ec573d019546522e
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 72aa065f2533..469d3531e522 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -4,34 +4,29 @@
   makeBinaryWrapper,
   nodejs,
   pnpm,
+  replaceVars,
   stdenv,
-  substitute,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "0-unstable-2024-07-08";
+  version = "0-unstable-2024-09-16";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
-    rev = "6a29ca395191e745f991b9a0643a2fa9a66c8730";
-    hash = "sha256-K7qNPF1vdqhNEjWcysnj20Qaltu3rnhi1bVnIEOTiuk=";
+    rev = "6de50fb35dbdb93be43f315a8c2651e90c5195a9";
+    hash = "sha256-fxkK1prrKfAmB5yqiOKdLPeJp/hO07KJNHLnYSQGPNE=";
   };
 
   patches = [
-    (substitute {
-      src = ./0001-fix-git-hash.patch;
-      substitutions = [
-        "--subst-var-by"
-        "GIT_HASH"
-        finalAttrs.src.rev
-      ];
+    (replaceVars ./0001-fix-git-hash.patch {
+      "GIT_HASH" = finalAttrs.src.rev;
     })
   ];
 
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-1Djef4QRLiEKr6ERtL0/IQSYp9dMq3cOCHPW4QnfaZU=";
+    hash = "sha256-+tlBJGJTkxjsXS0zj6rsn2j4FIQNh70gj8pVdOa3mlU=";
   };
 
   nativeBuildInputs = [
