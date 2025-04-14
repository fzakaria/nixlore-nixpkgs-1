From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/tests/firewall: add firewalld backend
Date: Mon, 14 Apr 2025 15:03:23 +0000
Message-ID: <398587.patch.2051b59942b5@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587/commits/2051b59942b5d5f6cf5413db19309f8ae0b77926
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  8 ++++++--
 nixos/tests/firewall.nix              | 20 ++++++++++++++------
 pkgs/by-name/fi/firewalld/package.nix |  5 +++++
 3 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0b4b244b263b..c6bd23538dee 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -569,11 +569,15 @@ in
   firejail = runTest ./firejail.nix;
   firewall = runTest {
     imports = [ ./firewall.nix ];
-    _module.args.nftables = false;
+    _module.args.backend = "iptables";
+  };
+  firewall-firewalld = runTest {
+    imports = [ ./firewall.nix ];
+    _module.args.backend = "firewalld";
   };
   firewall-nftables = runTest {
     imports = [ ./firewall.nix ];
-    _module.args.nftables = true;
+    _module.args.backend = "nftables";
   };
   firezone = runTest ./firezone/firezone.nix;
   fish = runTest ./fish.nix;
diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index 2adf54f007ad..31db36ef8dc1 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -1,10 +1,11 @@
 # Test the firewall module.
 
-{ lib, nftables, ... }:
+{ lib, backend, ... }:
 {
-  name = "firewall" + lib.optionalString nftables "-nftables";
+  name = "firewall-${backend}";
   meta = with lib.maintainers; {
     maintainers = [
+      prince213
       rvfg
       garyguo
     ];
@@ -59,7 +60,8 @@
             };
           };
         };
-        networking.nftables.enable = nftables;
+        services.firewalld.enable = backend == "firewalld";
+        networking.nftables.enable = backend != "iptables";
         services.httpd.enable = true;
         services.httpd.adminAddr = "foo@example.org";
 
@@ -80,7 +82,13 @@
   testScript =
     { nodes, ... }:
     let
-      unit = if nftables then "nftables" else "firewall";
+      unit = if backend == "iptables" then "firewall" else backend;
+      openPort =
+        if backend == "firewalld" then
+          "firewall-cmd --add-port=80/tcp"
+        else
+          "nixos-firewall-tool open tcp 80";
+      reset = if backend == "firewalld" then "firewall-cmd --reload" else "nixos-firewall-tool reset";
     in
     ''
       start_all()
@@ -101,11 +109,11 @@
       walled.succeed("ping -c 1 attacker >&2")
 
       # Open tcp port 80 at runtime
-      walled.succeed("nixos-firewall-tool open tcp 80")
+      walled.succeed("${openPort}")
       attacker.succeed("curl -v http://walled/ >&2")
 
       # Reset the firewall
-      walled.succeed("nixos-firewall-tool reset")
+      walled.succeed("${reset}")
       attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
 
       # If we stop the firewall, then connections should succeed.
diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index fbab1684c4e8..2a009be7de0b 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -26,6 +26,7 @@
   sysctl,
   wrapGAppsNoGuiHook,
   withGui ? false,
+  nixosTests,
 }:
 
 let
@@ -153,6 +154,10 @@ stdenv.mkDerivation rec {
     wrapPythonProgramsIn "$out/bin" "$out ${pythonPath}"
   '';
 
+  passthru.tests = {
+    firewall-firewalld = nixosTests.firewall-firewalld;
+  };
+
   meta = {
     description = "Firewall daemon with D-Bus interface";
     homepage = "https://firewalld.org";
