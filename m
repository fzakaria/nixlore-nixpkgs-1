From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emacsPackages.mu4e: make pname and version overridable
Date: Sun, 15 Sep 2024 21:18:45 +0000
Message-ID: <342147.patch.16f8c5365295@nixpkgs.nixlore.dev>
In-Reply-To: <342147@nixpkgs.nixlore.dev>
References: <342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342147/commits/16f8c5365295c816ae7eaef0caba019253e83ce3
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/mu4e/package.nix  | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
index 99cd5c6aa9e3..08dfeff50896 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
@@ -1,11 +1,8 @@
 { elpaBuild, mu }:
 
-let
+elpaBuild {
   pname = "mu4e";
   version = mu.mu4e.version;
-in
-elpaBuild {
-  inherit pname version;
 
   src = mu.mu4e;
 
@@ -17,7 +14,7 @@ elpaBuild {
   # "(elisp) Multi-file Packages" for elpaBuild to install
   postUnpack = ''
     pushd mu-*-mu4e
-    local content_directory=${pname}-${version}
+    local content_directory=$pname-$version
     mkdir $content_directory
     cp --verbose share/emacs/site-lisp/mu4e/*.el $content_directory/
     rm --verbose --force $content_directory/mu4e-autoloads.el
