From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/librenms-agent: add nixos test
Date: Fri, 01 Dec 2023 11:35:54 +0000
Message-ID: <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
In-Reply-To: <271427@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427/commits/5905b7b40d2d67fab8afaeb8555cf3bca7630ecc
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/librenms-agent.nix             | 25 ++++++++++++++++++++++
 pkgs/by-name/li/librenms-agent/package.nix |  4 +++-
 3 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/librenms-agent.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4ebf8d507b73..5a5489a447a5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -468,6 +468,7 @@ in {
   libinput = handleTest ./libinput.nix {};
   libreddit = handleTest ./libreddit.nix {};
   librenms = handleTest ./librenms.nix {};
+  librenms-agent = handleTest ./librenms-agent.nix {};
   libresprite = handleTest ./libresprite.nix {};
   libreswan = handleTest ./libreswan.nix {};
   librewolf = handleTest ./firefox.nix { firefoxPackage = pkgs.librewolf; };
diff --git a/nixos/tests/librenms-agent.nix b/nixos/tests/librenms-agent.nix
new file mode 100644
index 000000000000..27a3225d110e
--- /dev/null
+++ b/nixos/tests/librenms-agent.nix
@@ -0,0 +1,25 @@
+let
+  host = "127.0.0.1";
+  port = 6557;
+in import ./make-test-python.nix ({ pkgs, lib, ... }: {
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
+})
diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
index 05c1aba38cb9..41c80610988f 100644
--- a/pkgs/by-name/li/librenms-agent/package.nix
+++ b/pkgs/by-name/li/librenms-agent/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenv, lib, fetchFromGitHub, nixosTests }:
 
 stdenv.mkDerivation {
   pname = "librenms-agent";
@@ -20,6 +20,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = nixosTests.librenms-agent;
+
   meta = with lib; {
     description = "Agent that provides data to LibreNMS";
     homepage = "https://github.com/librenms/librenms-agent";
