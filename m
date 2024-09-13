From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elpa-(devel-)package: stop excluding dash
Date: Fri, 13 Sep 2024 23:17:27 +0000
Message-ID: <341690.patch.3a1334f7f9ba@nixpkgs.nixlore.dev>
In-Reply-To: <341690@nixpkgs.nixlore.dev>
References: <341690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341690/commits/3a1334f7f9ba7d9f3dd57b343da6fbf505dc06f8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dash was excluded[1] in 2016 because it was outdated.  I do not see
why it should still be excluded now.

[1]: https://github.com/NixOS/nixpkgs/commit/727a9ddea8675caf07a59ca274c773ea6cc8a97f
---
 .../editors/emacs/elisp-packages/elpa-devel-packages.nix        | 2 +-
 .../applications/editors/emacs/elisp-packages/elpa-packages.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
index a0fdf0e1cbc7..bd927e1fb919 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
@@ -45,7 +45,7 @@ self: let
       });
     };
 
-    super = removeAttrs imported [ "dash" ];
+    super = imported;
 
     overrides = {
       eglot = super.eglot.overrideAttrs (old: {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index 3a1a5c97a94f..2d1122e270fd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -45,7 +45,7 @@ self: let
       });
     };
 
-    super = removeAttrs imported [ "dash" ];
+    super = imported;
 
     overrides = {
       # upstream issue: Wrong type argument: arrayp, nil
