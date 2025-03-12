From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: add a test for withPackages wrapper
Date: Wed, 12 Mar 2025 18:58:10 +0000
Message-ID: <389315.patch.cbbdf40d99f4@nixpkgs.nixlore.dev>
In-Reply-To: <389315@nixpkgs.nixlore.dev>
References: <389315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389315/commits/cbbdf40d99f4ff4fea927ed5a7060cc6e5a3917d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/wrapper-test.nix      | 21 +++++++++++++++++++
 .../applications/editors/emacs/make-emacs.nix | 10 ++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test.nix

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
new file mode 100644
index 000000000000..f23c8afd8856
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
@@ -0,0 +1,21 @@
+{
+  runCommand,
+  emacs,
+  git,
+}:
+
+runCommand "test-emacs-withPackages-wrapper"
+  {
+    nativeBuildInputs = [
+      (emacs.pkgs.withPackages (
+        epkgs: with epkgs; [
+          magit
+        ]
+      ))
+      git # needed by magit
+    ];
+  }
+  ''
+    emacs --batch --eval="(require 'magit)"
+    touch $out
+  ''
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 4002b222084a..ef8a5d923822 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -128,6 +128,9 @@
   QuartzCore,
   UniformTypeIdentifiers,
   WebKit,
+
+  # test
+  callPackage,
 }:
 
 assert (withGTK3 && !withNS && variant != "macport") -> withX || withPgtk;
@@ -524,7 +527,12 @@ mkDerivation (finalAttrs: {
     inherit withTreeSitter;
     inherit withXwidgets;
     pkgs = recurseIntoAttrs (emacsPackagesFor finalAttrs.finalPackage);
-    tests = { inherit (nixosTests) emacs-daemon; };
+    tests = {
+      inherit (nixosTests) emacs-daemon;
+      withPackages = callPackage ./build-support/wrapper-test.nix {
+        emacs = finalAttrs.finalPackage;
+      };
+    };
   };
 
   meta = meta // {
