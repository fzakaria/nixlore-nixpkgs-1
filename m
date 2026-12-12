From: =?utf-8?q?Mathias_R=C3=BCdiger?= <ruediger@blueboot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripasso-cursive: fix build by using vendored libgit2
Date: Sat, 12 Dec 2026 17:39:58 +0000
Message-ID: <601439.patch.6aedd1ac7a5d@nixpkgs.nixlore.dev>
In-Reply-To: <601439@nixpkgs.nixlore.dev>
References: <601439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601439/commits/6aedd1ac7a5d2b6a3d86b538d24130443957a94f
X-GitHub-Login: mruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now sets LIBGIT2_NO_VENDOR=1 (#537108), but
ripasso-cursive's libgit2-sys 0.17.0+1.8.1 only accepts libgit2 1.8.x
while pkgs.libgit2 is 1.9. Re-export LIBGIT2_NO_VENDOR=0 so the
bundled libgit2 is used again, as it did before #537108.

Assisted-by: Claude Code (Sonnet 5)
---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fb5e4b50300b..688486fb721d 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -39,6 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "-p ripasso-cursive" ];
 
+  # libgit2-sys 0.17.0+1.8.1 requires libgit2 1.8.x, older than pkgs.libgit2 (1.9),
+  # so override cargoSetupHook's LIBGIT2_NO_VENDOR=1 and use the vendored copy.
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
+
   nativeBuildInputs = [
     gpgme
     installShellFiles
