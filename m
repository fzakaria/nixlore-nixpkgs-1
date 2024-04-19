From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/stirling-pdf: init
Date: Fri, 19 Apr 2024 13:20:50 +0000
Message-ID: <305307.patch.402e098817da@nixpkgs.nixlore.dev>
In-Reply-To: <305307@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307/commits/402e098817da0b7bfd0177c27f7cf311cefba066
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/stirling-pdf.nix             | 22 ++++++++++++++++++++++
 pkgs/by-name/st/stirling-pdf/package.nix |  5 +++++
 3 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/stirling-pdf.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d4da32c44990..df8022f8aadf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -857,6 +857,7 @@ in {
   starship = handleTest ./starship.nix {};
   static-web-server = handleTest ./web-servers/static-web-server.nix {};
   step-ca = handleTestOn ["x86_64-linux"] ./step-ca.nix {};
+  stirling-pdf = handleTest ./stirling-pdf.nix {};
   stratis = handleTest ./stratis {};
   strongswan-swanctl = handleTest ./strongswan-swanctl.nix {};
   stub-ld = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stub-ld.nix {};
diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
new file mode 100644
index 000000000000..1e7a9dde52a2
--- /dev/null
+++ b/nixos/tests/stirling-pdf.nix
@@ -0,0 +1,22 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+
+  {
+    name = "stirling-pdf";
+    meta.maintainers = with lib.maintainers; [ thubrecht ];
+
+    nodes.machine = {
+      services.stirling-pdf = {
+        enable = true;
+        port = 3000;
+      };
+    };
+
+    testScript = ''
+      machine.start()
+      machine.wait_for_unit("stirling-pdf.service")
+      machine.wait_for_open_port(3000)
+      machine.succeed("curl --fail http://localhost:3000/")
+    '';
+  }
+)
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index dcd4f61d8102..9648bc52af7d 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -7,6 +7,7 @@
   perl,
   makeWrapper,
   jre,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -102,6 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) stirling-pdf;
+  };
+
   meta = {
     changelog = "https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/${finalAttrs.src.rev}";
     description = "A locally hosted web application that allows you to perform various operations on PDF files";
