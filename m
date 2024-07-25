From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: Fix 'disallowedRequisites' error
Date: Thu, 25 Jul 2024 22:26:29 +0000
Message-ID: <330026.patch.25cde6f2561e@nixpkgs.nixlore.dev>
In-Reply-To: <330026@nixpkgs.nixlore.dev>
References: <330026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330026/commits/25cde6f2561eff183413441025b8e7929968d481
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 82150b9ba161..a7fffcac58e3 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -68,8 +68,6 @@ in {
     pname = "neovim-unwrapped";
     version = "0.10.1";
 
-    __structuredAttrs = true;
-
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "neovim";
@@ -147,7 +145,8 @@ in {
       find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
     '';
     # check that the above patching actually works
-    disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
+    __structuredAttrs = true;
+    outputChecks.out.disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
 
     cmakeFlagsArray = [
       # Don't use downloaded dependencies. At the end of the configurePhase one
