From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: fix disallowedRequisites check
Date: Thu, 29 Aug 2024 20:38:12 +0000
Message-ID: <338261.patch.deec4c2213f8@nixpkgs.nixlore.dev>
In-Reply-To: <338261@nixpkgs.nixlore.dev>
References: <338261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338261/commits/deec4c2213f8bbe95c517403d96f0f8864c22d5c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://nix.dev/manual/nix/2.18/release-notes/rl-2.2 or https://nix.dev/manual/nix/2.18/language/advanced-attributes#adv-attr-outputChecks
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index b40ffac4a3a6..674d714c84dc 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -147,7 +147,7 @@ in {
       find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
     '';
     # check that the above patching actually works
-    disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
+    outputChecks.out.disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
 
     cmakeFlagsArray = [
       # Don't use downloaded dependencies. At the end of the configurePhase one
