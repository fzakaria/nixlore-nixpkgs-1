From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] emacs: patch upstream bug#765743
Date: Thu, 10 Jul 2025 16:47:53 +0000
Message-ID: <424100.patch.bd9d84f95373@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/bd9d84f95373ce620355b8775d71c3a2eb2b9e71
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/el-easydraw/package.nix   | 3 ---
 .../editors/emacs/elisp-packages/melpa-packages.nix          | 3 ---
 pkgs/applications/editors/emacs/sources.nix                  | 5 +++++
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
index e5bb50be31b4..211aaf2df4be 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
@@ -21,9 +21,6 @@ melpaBuild {
 
   files = ''(:defaults "msg")'';
 
-  # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=76573
-  ignoreCompilationError = true;
-
   passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 5fbf5479a5d6..803fd7ba3ed4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -851,9 +851,6 @@ let
           # Optimizer error: too much on the stack
           ack-menu = ignoreCompilationError super.ack-menu;
 
-          # https://github.com/skeeto/emacs-aio/issues/31
-          aio = ignoreCompilationError super.aio;
-
           # https://github.com/gongo/airplay-el/issues/2
           airplay = addPackageRequires super.airplay [ self.request-deferred ];
 
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index c8bea20543b1..ee18fef14b06 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -119,6 +119,11 @@ in
         url = "https://git.savannah.gnu.org/cgit/emacs.git/patch/?id=53a5dada413662389a17c551a00d215e51f5049f";
         hash = "sha256-AEvsQfpdR18z6VroJkWoC3sBoApIYQQgeF/P2DprPQ8=";
       })
+      (fetchpatch {
+        # bug#76573
+        url = "https://git.savannah.gnu.org/cgit/emacs.git/patch/?id=05ecb2b8f0216aa3f391ee661aad4d61fd6aed0e";
+        hash = "sha256-fvnHMvuqwQseVrDpVpnzSaoWfXrR5tsjIib7+lhRGII=";
+      })
     ];
   });
 
