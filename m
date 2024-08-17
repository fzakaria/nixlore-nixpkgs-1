From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.p4-16-mode: fix build
Date: Sat, 17 Aug 2024 22:42:07 +0000
Message-ID: <335476.patch.8f295e4d4221@nixpkgs.nixlore.dev>
In-Reply-To: <335476@nixpkgs.nixlore.dev>
References: <335476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335476/commits/8f295e4d422130d9beba34564f37d42e33e93811
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/269588786
---
 .../elisp-packages/nongnu-devel-packages.nix   | 18 +++++++++++++++++-
 .../emacs/elisp-packages/nongnu-packages.nix   | 15 +++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
index 01bca0ff1f8a..7b156aeaaa49 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
@@ -35,7 +35,23 @@ let
 
       super = imported;
 
-      overrides = { };
+      overrides = {
+        p4-16-mode = super.p4-16-mode.overrideAttrs {
+          # workaround https://github.com/NixOS/nixpkgs/issues/301795
+          prePatch = ''
+            mkdir tmp-untar-dir
+            pushd tmp-untar-dir
+
+            tar --extract --verbose --file=$src
+            content_directory=$(echo p4-16-mode-*)
+            cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
+            src=$PWD/$content_directory.tar
+            tar --create --verbose --file=$src $content_directory
+
+            popd
+          '';
+        };
+      };
 
     in
     super // overrides
diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
index cd32a8bd3975..ce13179ca1ea 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
@@ -30,6 +30,21 @@ self: let
     super = imported;
 
     overrides = {
+      p4-16-mode = super.p4-16-mode.overrideAttrs {
+        # workaround https://github.com/NixOS/nixpkgs/issues/301795
+        prePatch = ''
+          mkdir tmp-untar-dir
+          pushd tmp-untar-dir
+
+          tar --extract --verbose --file=$src
+          content_directory=$(echo p4-16-mode-*)
+          cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
+          src=$PWD/$content_directory.tar
+          tar --create --verbose --file=$src $content_directory
+
+          popd
+        '';
+      };
     };
 
   in super // overrides);
