From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacsPackages.twtxt: ignore compilation error
Date: Sat, 01 Feb 2025 02:55:20 +0000
Message-ID: <378426.patch.e939e32f6fef@nixpkgs.nixlore.dev>
In-Reply-To: <378426@nixpkgs.nixlore.dev>
References: <378426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378426/commits/e939e32f6fefb6a119fd7f9cf575704a1b363bfd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to read a file in $HOME during compilation.
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 6375059ddef7..c632a27869be 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1603,6 +1603,8 @@ let
 
         tramp-hdfs = ignoreCompilationError super.tramp-hdfs; # elisp error
 
+        twtxt = ignoreCompilationError super.twtxt; # needs to read ~/twtxt.txt
+
         universal-emotions-emoticons = ignoreCompilationError super.universal-emotions-emoticons; # elisp error
 
         use-package-el-get = addPackageRequires super.use-package-el-get [ self.el-get ];
