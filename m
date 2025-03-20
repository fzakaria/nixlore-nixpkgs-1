From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] previewqt: 3.0 -> 4.0
Date: Thu, 20 Mar 2025 14:28:43 +0000
Message-ID: <391576.patch.075975b966d3@nixpkgs.nixlore.dev>
In-Reply-To: <391576@nixpkgs.nixlore.dev>
References: <391576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391576/commits/075975b966d3aeb678c4dbc2c1ce654953c43f06
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/previewqt/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index 3b5f60cedb28..3dede06815d3 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -18,14 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "previewqt";
-  version = "3.0";
+  version = "4.0";
 
   src = fetchFromGitLab {
-    name = "previewqt-sources-${finalAttrs.version}";
     owner = "lspies";
     repo = "previewqt";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-cDtqgezKGgSdhw8x1mM4cZ0H3SfUPEyWP6rRD+kRwXc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wzMo5igLTVxUo3E8X2mRbOTuhW3CS4fISgVntgPbZlY=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_FREEIMAGE" false)
+  ];
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
     mv $out/bin/previewqt.app $out/Applications
