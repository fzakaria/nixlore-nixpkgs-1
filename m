From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] textlint: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:39:43 +0000
Message-ID: <601194.patch.8101e4554ce2@nixpkgs.nixlore.dev>
In-Reply-To: <601194@nixpkgs.nixlore.dev>
References: <601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601194/commits/8101e4554ce267fa28e8de79cb814a85ac901898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlint/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 5978ed07c317..5e77348a41a6 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   nodejs-slim,
   pnpm_10,
@@ -63,6 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dWcLm8cTo8LC6IqMEe1zDxVJ7ioytKigEwYna6hiO8A=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     nodejs-slim
@@ -70,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm_10
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of the node_modules/.bin shims
+  ];
+
   buildPhase = ''
     runHook preBuild
 
