From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: factor out common overrides for nongnu packages
Date: Sat, 14 Sep 2024 05:45:05 +0000
Message-ID: <341745.patch.e2479ad6d8ef@nixpkgs.nixlore.dev>
In-Reply-To: <341745@nixpkgs.nixlore.dev>
References: <341745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341745/commits/e2479ad6d8efc470cf6e20fa81893ad5c26695f3
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nongnu-common-overrides.nix               | 21 +++++++++++++
 .../elisp-packages/nongnu-devel-packages.nix  | 31 +++++++------------
 .../emacs/elisp-packages/nongnu-packages.nix  | 25 ++++-----------
 pkgs/top-level/emacs-packages.nix             |  4 +--
 4 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
new file mode 100644
index 000000000000..d6ac00a3a817
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
@@ -0,0 +1,21 @@
+pkgs:
+
+self: super:
+
+{
+  p4-16-mode = super.p4-16-mode.overrideAttrs {
+    # workaround https://github.com/NixOS/nixpkgs/issues/301795
+    prePatch = ''
+      mkdir tmp-untar-dir
+      pushd tmp-untar-dir
+
+      tar --extract --verbose --file=$src
+      content_directory=$(echo p4-16-mode-*)
+      cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
+      src=$PWD/$content_directory.tar
+      tar --create --verbose --file=$src $content_directory
+
+      popd
+    '';
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
index 7b156aeaaa49..8cbcd0a71119 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
@@ -10,7 +10,11 @@
   3. Run `git commit -m "nongnu-devel-packages $(date -Idate)" -- nongnu-devel-generated.nix`
 */
 
-{ lib, buildPackages }:
+{
+  lib,
+  pkgs,
+  buildPackages,
+}:
 
 self:
 let
@@ -35,26 +39,15 @@ let
 
       super = imported;
 
-      overrides = {
-        p4-16-mode = super.p4-16-mode.overrideAttrs {
-          # workaround https://github.com/NixOS/nixpkgs/issues/301795
-          prePatch = ''
-            mkdir tmp-untar-dir
-            pushd tmp-untar-dir
-
-            tar --extract --verbose --file=$src
-            content_directory=$(echo p4-16-mode-*)
-            cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
-            src=$PWD/$content_directory.tar
-            tar --create --verbose --file=$src $content_directory
-
-            popd
-          '';
-        };
-      };
+      commonOverrides = import ./nongnu-common-overrides.nix pkgs;
+
+      overrides = self: super: { };
 
     in
-    super // overrides
+    let
+      super' = super // (commonOverrides self super);
+    in
+    super' // (overrides self super')
   );
 
 in
diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
index ce13179ca1ea..4466621b3926 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
@@ -12,7 +12,7 @@ To update the list of packages from nongnu (ELPA),
 
 */
 
-{ lib, buildPackages }:
+{ lib, pkgs, buildPackages }:
 
 self: let
 
@@ -29,24 +29,11 @@ self: let
 
     super = imported;
 
-    overrides = {
-      p4-16-mode = super.p4-16-mode.overrideAttrs {
-        # workaround https://github.com/NixOS/nixpkgs/issues/301795
-        prePatch = ''
-          mkdir tmp-untar-dir
-          pushd tmp-untar-dir
-
-          tar --extract --verbose --file=$src
-          content_directory=$(echo p4-16-mode-*)
-          cp --verbose $content_directory/p4-16-mode-pkg.el $content_directory/p4-pkg.el
-          src=$PWD/$content_directory.tar
-          tar --create --verbose --file=$src $content_directory
-
-          popd
-        '';
-      };
-    };
+    commonOverrides = import ./nongnu-common-overrides.nix pkgs;
+
+    overrides = self: super: { };
 
-  in super // overrides);
+  in
+  let super' = super // (commonOverrides self super); in super' // (overrides self super'));
 
 in generateNongnu { }
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 837155a55407..968bf2a2800a 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -34,12 +34,12 @@ let
   };
 
   mkNongnuDevelPackages = { pkgs, lib }: import ../applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix {
-    inherit (pkgs) buildPackages;
+    inherit (pkgs) pkgs buildPackages;
     inherit lib;
   };
 
   mkNongnuPackages = { pkgs, lib }: import ../applications/editors/emacs/elisp-packages/nongnu-packages.nix {
-    inherit (pkgs) buildPackages;
+    inherit (pkgs) pkgs buildPackages;
     inherit lib;
   };
 
