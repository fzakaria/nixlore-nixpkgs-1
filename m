From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.elisp-ffi: fix build on darwin
Date: Sun, 25 Aug 2024 00:31:59 +0000
Message-ID: <337131.patch.dc9f5c05e228@nixpkgs.nixlore.dev>
In-Reply-To: <337131@nixpkgs.nixlore.dev>
References: <337131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337131/commits/dc9f5c05e228c1b30aef91664ea0c1829a7abd50
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/270423028
---
 .../emacs/elisp-packages/manual-packages/elisp-ffi/package.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
index 59922d11a39e..23bc76eaa525 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
@@ -24,7 +24,7 @@ melpaBuild {
 
   preBuild = ''
     mv ffi.el elisp-ffi.el
-    make
+    make CXX=$CXX
   '';
 
   ignoreCompilationError = false;
