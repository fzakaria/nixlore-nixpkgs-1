From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] maintainers/scripts/nixos-tests-for-files.nix: Move and clarify intent
Date: Wed, 04 Jun 2025 12:55:47 +0000
Message-ID: <413892.patch.2071cbbe8135@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/2071cbbe8135060f57f75cdb6c06b7a2ab67596a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/nixos-tests-for-files.nix         | 25 -----------------
 maintainers/scripts/nixos-tests-for-files.nix | 28 +++++++++++++++++++
 2 files changed, 28 insertions(+), 25 deletions(-)
 delete mode 100644 maintainers/nixos-tests-for-files.nix
 create mode 100644 maintainers/scripts/nixos-tests-for-files.nix

diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix
deleted file mode 100644
index 4d46733b3a22..000000000000
--- a/maintainers/nixos-tests-for-files.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-/**
-  Returns a list of tests for a given list of NixOS module files (and/or other files which will be ignored).
-
-  A more detailed structure than a list is available in the `meta.tests` option value.
-
-  Example:
-    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ ./nixos/modules/services/databases/postgresql.nix ]'
-*/
-{
-  files,
-  system ? builtins.currentSystem,
-}:
-
-let
-  pkgs = import ../. {
-    config = { };
-    overlays = [ ];
-    inherit system;
-  };
-  sample = pkgs.nixos {
-    imports = [ ../nixos/modules/virtualisation/qemu-vm.nix ];
-  };
-in
-# See nixos/modules/misc/meta.nix or :doc on an evaluated NixOS
-sample.config.meta.tests.filterForNixBuild files
diff --git a/maintainers/scripts/nixos-tests-for-files.nix b/maintainers/scripts/nixos-tests-for-files.nix
new file mode 100644
index 000000000000..f8e7fa3b0978
--- /dev/null
+++ b/maintainers/scripts/nixos-tests-for-files.nix
@@ -0,0 +1,28 @@
+/**
+  Returns a list of tests for a given list of NixOS module files (and/or other files which will be ignored).
+
+  This is a convenience wrapper for use with `nix-build`.
+
+  A more detailed structure than a list is available in the `meta.tests` option value.
+
+  Example usage (to be run from the Nixpkgs root):
+    nix-build maintainers/scripts/nixos-tests-for-files.nix --arg files '[ ./nixos/modules/services/databases/postgresql.nix ]'
+*/
+{
+  files,
+  system ? builtins.currentSystem,
+# NOTE: if you need finer control, you are encouraged to use `config.meta.tests` directly
+}:
+
+let
+  pkgs = import ../.. {
+    config = { };
+    overlays = [ ];
+    inherit system;
+  };
+  sample = pkgs.nixos {
+    imports = [ ../../nixos/modules/virtualisation/qemu-vm.nix ];
+  };
+in
+# See nixos/modules/misc/meta.nix or :doc on an evaluated NixOS
+sample.config.meta.tests.filterForNixBuild files
