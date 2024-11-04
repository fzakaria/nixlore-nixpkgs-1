From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.org-xlatex: fix xwidgets dependency
Date: Mon, 04 Nov 2024 21:57:13 +0000
Message-ID: <353716.patch.c7f267637fb2@nixpkgs.nixlore.dev>
In-Reply-To: <353716@nixpkgs.nixlore.dev>
References: <353716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353716/commits/c7f267637fb2ed33c7d420777a0f1e6e29637948
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/melpa-packages.nix      | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 7a9cc7038bf5..5b50a770543b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1381,6 +1381,22 @@ let
         # TODO report to upstream
         org-kindle = addPackageRequires super.org-kindle [ self.dash ];
 
+        # Requires xwidgets compiled into emacs and so fails with the
+        # default, non-GTK package. Override the package to ensure
+        # that xwidgets are available and the package can build.
+        org-xlatex = let
+          org-xlatex = super.org-xlatex.overrideAttrs (old: {
+            nativeBuildInputs = builtins.map
+              (p: if p.pname == "emacs" then pkgs.emacs-gtk else p)
+              old.nativeBuildInputs;
+          });
+          in
+          # Similarly, we can't build in xwidgets on Darwin, so mark
+          # it broken in that case.
+          if pkgs.stdenv.hostPlatform.isDarwin
+          then markBroken org-xlatex
+          else org-xlatex;
+
         org-special-block-extras = ignoreCompilationError super.org-special-block-extras; # elisp error
 
         org-trello = ignoreCompilationError super.org-trello; # elisp error
