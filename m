From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] neovim: Use cmakeFlagsArray instead of cmakeFlags
Date: Sun, 05 May 2024 15:35:18 +0000
Message-ID: <309297.patch.fb09556b12b9@nixpkgs.nixlore.dev>
In-Reply-To: <309297@nixpkgs.nixlore.dev>
References: <309297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309297/commits/fb09556b12b99360df5d65994f312a25efa6a795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes neovim on platforms where luajit is not supported
---
 pkgs/applications/editors/neovim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index b29e020cbf61..0dd8ca8a0877 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -148,7 +148,7 @@ in {
     # check that the above patching actually works
     disallowedRequisites = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;
 
-    cmakeFlags = [
+    cmakeFlagsArray = [
       # Don't use downloaded dependencies. At the end of the configurePhase one
       # can spot that cmake says this option was "not used by the project".
       # That's because all dependencies were found and
