From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/tests/glitchtip: init
Date: Thu, 02 May 2024 23:21:56 +0000
Message-ID: <308647.patch.9d4b99705b45@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/9d4b99705b4531d56716b4532d331b8cae7459c1
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/glitchtip.nix             | 21 +++++++++++++++++++++
 pkgs/by-name/gl/glitchtip/package.nix |  5 +++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/glitchtip.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b9a6311eaf35..ab29b681b545 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -365,6 +365,7 @@ in {
   gitolite = handleTest ./gitolite.nix {};
   gitolite-fcgiwrap = handleTest ./gitolite-fcgiwrap.nix {};
   glance = runTest ./glance.nix;
+  glitchtip = handleTest ./glitchtip.nix {};
   glusterfs = handleTest ./glusterfs.nix {};
   gnome = handleTest ./gnome.nix {};
   gnome-extensions = handleTest ./gnome-extensions.nix {};
diff --git a/nixos/tests/glitchtip.nix b/nixos/tests/glitchtip.nix
new file mode 100644
index 000000000000..e0f8acd311d6
--- /dev/null
+++ b/nixos/tests/glitchtip.nix
@@ -0,0 +1,21 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+with lib;
+
+{
+  name = "glitchtip";
+  meta.maintainers = with maintainers; [ soyouzpanda ];
+
+  nodes.machine = { ... }:
+    {
+      services.glitchtip = {
+        enable = true;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("glitchtip.service")
+    machine.wait_for_open_port(8080)
+    machine.succeed("curl --fail http://127.0.0.1:8080")
+  '';
+})
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index e05f88fe15de..ec888ee4f791 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -4,6 +4,7 @@
 , callPackage
 , stdenv
 , makeWrapper
+, nixosTests
 }:
 let
   pythonPackages = with python311.pkgs; [
@@ -66,6 +67,10 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit frontend;
+
+    tests = {
+      inherit (nixosTests) glitchtip;
+    };
   };
 
   buildPhase = ''
