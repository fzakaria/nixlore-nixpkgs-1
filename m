From: "Max Niederman" <max@maxniederman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/photonvision: init
Date: Tue, 06 Feb 2024 07:54:41 +0000
Message-ID: <286685.patch.ea7101783c47@nixpkgs.nixlore.dev>
In-Reply-To: <286685@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685/commits/ea7101783c474ba072fa565e3ecc0e5c530ef61b
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/photonvision.nix             | 21 +++++++++++++++++++++
 pkgs/by-name/ph/photonvision/package.nix |  5 +++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/photonvision.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c2114098fe05..94d4e95bc031 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -679,6 +679,7 @@ in {
   pgjwt = handleTest ./pgjwt.nix {};
   pgmanage = handleTest ./pgmanage.nix {};
   phosh = handleTest ./phosh.nix {};
+  photonvision = handleTest ./photonvision.nix {};
   photoprism = handleTest ./photoprism.nix {};
   php = handleTest ./php {};
   php81 = handleTest ./php { php = pkgs.php81; };
diff --git a/nixos/tests/photonvision.nix b/nixos/tests/photonvision.nix
new file mode 100644
index 000000000000..2cadaa4bc02e
--- /dev/null
+++ b/nixos/tests/photonvision.nix
@@ -0,0 +1,21 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+{
+  name = "photonvision";
+
+  nodes = {
+    machine = { pkgs, ... }: {
+      services.photonvision = {
+        enable = true;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("photonvision.service")
+    machine.wait_for_open_port(5800)
+  '';
+
+  meta.maintainers = with lib.maintainers; [ max-niederman ];
+})
+
diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
index 6a6f4cc14b18..e36f5393bbbf 100644
--- a/pkgs/by-name/ph/photonvision/package.nix
+++ b/pkgs/by-name/ph/photonvision/package.nix
@@ -5,6 +5,7 @@
 , temurin-jre-bin-11
 , bash
 , suitesparse
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -39,6 +40,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    starts-web-server = nixosTests.photonvision;
+  };
+
   meta = with lib; {
     description = "The free, fast, and easy-to-use computer vision solution for the FIRST Robotics Competition";
     homepage = "https://photonvision.org/";
