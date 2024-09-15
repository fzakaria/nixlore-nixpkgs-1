From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emacsPackages.mu4e: build package tarball in postBuild instead
Date: Sun, 15 Sep 2024 21:18:46 +0000
Message-ID: <342147.patch.be4319b9186a@nixpkgs.nixlore.dev>
In-Reply-To: <342147@nixpkgs.nixlore.dev>
References: <342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342147/commits/be4319b9186a4b4140d9b09f7671f77009d066da
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/mu4e/package.nix     | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
index 08dfeff50896..8afe2b5dc86d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
@@ -12,8 +12,7 @@ elpaBuild {
 
   # prepare a multi-file package tar archive according to info
   # "(elisp) Multi-file Packages" for elpaBuild to install
-  postUnpack = ''
-    pushd mu-*-mu4e
+  postBuild = ''
     local content_directory=$pname-$version
     mkdir $content_directory
     cp --verbose share/emacs/site-lisp/mu4e/*.el $content_directory/
@@ -21,7 +20,6 @@ elpaBuild {
     cp --verbose share/info/* $content_directory/
     src=$PWD/$content_directory.tar
     tar --create --verbose --file=$src $content_directory
-    popd
   '';
 
   ignoreCompilationError = false;
