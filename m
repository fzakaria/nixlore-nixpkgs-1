From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTest.lact: init
Date: Wed, 28 May 2025 11:01:36 +0000
Message-ID: <411707.patch.322c443af162@nixpkgs.nixlore.dev>
In-Reply-To: <411707@nixpkgs.nixlore.dev>
References: <411707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411707/commits/322c443af1629e292feb6c6c48280dddfa0aece1
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/lact.nix             | 18 ++++++++++++++++++
 pkgs/by-name/la/lact/package.nix |  4 ++++
 3 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/lact.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 747ce6390695..a91b390baa91 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -714,6 +714,7 @@ in
   kthxbye = runTest ./kthxbye.nix;
   kubernetes = handleTestOn [ "x86_64-linux" ] ./kubernetes { };
   kubo = import ./kubo { inherit recurseIntoAttrs runTest; };
+  lact = runTest ./lact.nix;
   ladybird = runTest ./ladybird.nix;
   languagetool = runTest ./languagetool.nix;
   lanraragi = runTest ./lanraragi.nix;
diff --git a/nixos/tests/lact.nix b/nixos/tests/lact.nix
new file mode 100644
index 000000000000..ebfda66ad11e
--- /dev/null
+++ b/nixos/tests/lact.nix
@@ -0,0 +1,18 @@
+{ pkgs, ... }:
+{
+  name = "lact";
+  meta = {
+    inherit (pkgs.lact.meta) maintainers;
+  };
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      services.lact.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("lactd.service")
+    machine.wait_for_file("/run/lactd.sock")
+  '';
+}
diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 8da5d876e930..98d799aad363 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -14,6 +14,7 @@
   coreutils,
   systemdMinimal,
   nix-update-script,
+  nixosTests,
   hwdata,
   fuse3,
   autoAddDriverRunpath,
@@ -113,6 +114,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru.updateScript = nix-update-script { };
+  passthru.tests = {
+    inherit (nixosTests) lact;
+  };
 
   meta = {
     description = "Linux GPU Configuration Tool for AMD and NVIDIA";
