From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/librenms-agent: add nixos test
Date: Mon, 30 Jun 2025 12:13:49 +0000
Message-ID: <421228.patch.9be9f909b193@nixpkgs.nixlore.dev>
In-Reply-To: <421228@nixpkgs.nixlore.dev>
References: <421228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421228/commits/9be9f909b193721175e9a7d12646a1e93816388c
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/librenms-agent.nix             | 27 ++++++++++++++++++++++
 pkgs/by-name/li/librenms-agent/package.nix |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 nixos/tests/librenms-agent.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 77853f70dbc3..5ad86054a7bd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -843,6 +843,7 @@ in
   lemurs-xorg-script = runTest ./lemurs/lemurs-xorg-script.nix;
   libinput = runTest ./libinput.nix;
   librenms = runTest ./librenms.nix;
+  librenms-agent = runTest ./librenms-agent.nix;
   libresprite = runTest ./libresprite.nix;
   libreswan = runTest ./libreswan.nix;
   libreswan-nat = runTest ./libreswan-nat.nix;
diff --git a/nixos/tests/librenms-agent.nix b/nixos/tests/librenms-agent.nix
new file mode 100644
index 000000000000..05c24cf61398
--- /dev/null
+++ b/nixos/tests/librenms-agent.nix
@@ -0,0 +1,27 @@
+{ pkgs, ... }:
+let
+  host = "127.0.0.1";
+  port = 6557;
+in
+{
+  name = "librenms-agent";
+
+  nodes.librenms-agent = {
+    environment.systemPackages = with pkgs; [
+      inetutils
+    ];
+
+    services.librenms-agent = {
+      enable = true;
+      port = port;
+      ipAddressAllow = [ host ];
+      openFirewall = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("sockets.target")
+    machine.succeed("telnet ${host} ${toString port} | grep AgentOS");
+  '';
+}
diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
index 284b0f9272cd..721fc7bb1d86 100644
--- a/pkgs/by-name/li/librenms-agent/package.nix
+++ b/pkgs/by-name/li/librenms-agent/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  nixosTests,
   testers,
   librenms-agent,
 }:
@@ -27,6 +28,7 @@ stdenv.mkDerivation {
   '';
 
   passthru.tests = {
+    nixos = nixosTests.librenms-agent;
     version = testers.testVersion { package = librenms-agent; };
   };
 
