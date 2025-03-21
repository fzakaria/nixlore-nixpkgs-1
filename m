From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.elfeed: patch in curl program path
Date: Fri, 21 Mar 2025 11:34:10 +0000
Message-ID: <391824.patch.25c06daf85b7@nixpkgs.nixlore.dev>
In-Reply-To: <391824@nixpkgs.nixlore.dev>
References: <391824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391824/commits/25c06daf85b7a08295d81f6ed1c34176f48c02c9
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index dc2a8eb631b1..34839a5d4a61 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1061,6 +1061,13 @@ let
         # missing optional dependencies
         ekg = addPackageRequires super.ekg [ self.denote ];
 
+        elfeed = super.elfeed.overrideAttrs (attrs: {
+          postPatch = attrs.postPatch or "" + ''
+            substituteInPlace elfeed-curl.el \
+              --replace-fail 'elfeed-curl-program-name "curl"' 'elfeed-curl-program-name "${lib.getExe pkgs.curl}"'
+          '';
+        });
+
         elisp-sandbox = ignoreCompilationError super.elisp-sandbox; # elisp error
 
         elnode = ignoreCompilationError super.elnode; # elisp error
