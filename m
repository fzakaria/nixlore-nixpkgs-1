From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] emacsPackages."@": fix build
Date: Mon, 23 Sep 2024 09:46:21 +0000
Message-ID: <343925.patch.207d89c1e7f0@nixpkgs.nixlore.dev>
In-Reply-To: <343925@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925/commits/207d89c1e7f072496c242f15290ed3422eb8bf25
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 0530af85cde0..4a916958f2c1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -39,6 +39,7 @@ let
     fix-rtags
     fixRequireHelmCore
     ignoreCompilationError
+    ignoreCompilationErrorIfOlder
     markBroken
     mkHome
     ;
@@ -733,6 +734,9 @@ let
           })
           else super.osx-dictionary;
 
+        # https://github.com/skeeto/at-el/issues/9
+        "@" = ignoreCompilationErrorIfOlder super."@" "20240923.1318";
+
         abgaben = addPackageRequires (mkHome super.abgaben) [ self.mu4e ];
 
         # https://github.com/afroisalreadyinu/abl-mode/issues/9
