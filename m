From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lauti.tests: fix the eval
Date: Wed, 28 May 2025 17:43:57 +0000
Message-ID: <411823.patch.342c8ac9ec68@nixpkgs.nixlore.dev>
In-Reply-To: <411823@nixpkgs.nixlore.dev>
References: <411823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411823/commits/342c8ac9ec680ad50b1f2bb9b5922bd6872c72fe
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a rename of the attribute the test references were fixed, but not
the test itself. This caused eval failures like:

    $ nix build --no-link -f. lauti.tests
    error:
       … while evaluating the attribute 'lauti'
         at pkgs/by-name/la/lauti/package.nix:45:26:
           44|   passthru.tests = {
           45|     inherit (nixosTests) lauti;
             |                          ^
           46|   };

THe change renames the test as well.
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/eintopf.nix   | 24 ------------------------
 nixos/tests/lauti.nix     | 24 ++++++++++++++++++++++++
 3 files changed, 25 insertions(+), 25 deletions(-)
 delete mode 100644 nixos/tests/eintopf.nix
 create mode 100644 nixos/tests/lauti.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 510680a11c2a..2f5d6c26ea16 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -420,7 +420,7 @@ in
   ecryptfs = runTest ./ecryptfs.nix;
   fscrypt = runTest ./fscrypt.nix;
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
-  eintopf = runTest ./eintopf.nix;
+  lauti = runTest ./lauti.nix;
   ejabberd = runTest ./xmpp/ejabberd.nix;
   elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
   emacs-daemon = runTest ./emacs-daemon.nix;
diff --git a/nixos/tests/eintopf.nix b/nixos/tests/eintopf.nix
deleted file mode 100644
index 11e1158456f1..000000000000
--- a/nixos/tests/eintopf.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-
-{
-  name = "eintopf";
-  meta.maintainers = with lib.maintainers; [ onny ];
-
-  nodes = {
-    eintopf = {
-      services.eintopf.enable = true;
-    };
-  };
-
-  testScript = ''
-    eintopf.start
-    eintopf.wait_for_unit("eintopf.service")
-    eintopf.wait_for_open_port(3333)
-    eintopf.succeed("curl -sSfL http://eintopf:3333 | grep 'No events available'")
-  '';
-
-}
diff --git a/nixos/tests/lauti.nix b/nixos/tests/lauti.nix
new file mode 100644
index 000000000000..11e1158456f1
--- /dev/null
+++ b/nixos/tests/lauti.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "eintopf";
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+  nodes = {
+    eintopf = {
+      services.eintopf.enable = true;
+    };
+  };
+
+  testScript = ''
+    eintopf.start
+    eintopf.wait_for_unit("eintopf.service")
+    eintopf.wait_for_open_port(3333)
+    eintopf.succeed("curl -sSfL http://eintopf:3333 | grep 'No events available'")
+  '';
+
+}
