From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] emacs: remove redundant doCheck from genericBuild
Date: Sun, 28 Jul 2024 06:33:21 +0000
Message-ID: <330589.patch.675dcef30ad2@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589/commits/675dcef30ad23f3b17066c7b11722f581b90798c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value of doCheck is false.
---
 pkgs/applications/editors/emacs/build-support/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index afccde30f1bf..16632e97eca0 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -62,8 +62,6 @@ stdenv.mkDerivation (finalAttrs: ({
 
   inherit setupHook;
 
-  doCheck = false;
-
   meta = {
     broken = false;
     platforms = emacs.meta.platforms;
