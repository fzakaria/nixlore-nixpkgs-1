From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/cmk-agent: init tests
Date: Thu, 17 Apr 2025 13:18:05 +0000
Message-ID: <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463/commits/50a4475ed2c11e047388e3c6dad95fceb0f4f0e7
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Chaostheorie <cobalt@cobalt.rocks>
---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/checkmk-agent.nix             | 17 +++++++++++++++++
 pkgs/by-name/ch/checkmk-agent/package.nix |  5 +++++
 3 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/checkmk-agent.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fe00d1460afe..cfb72e203daa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -360,6 +360,7 @@ in
   cfssl = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix;
   cgit = runTest ./cgit.nix;
   charliecloud = runTest ./charliecloud.nix;
+  checkmk-agent = runTest ./checkmk-agent.nix;
   chhoto-url = runTest ./chhoto-url.nix;
   chromadb = runTest ./chromadb.nix;
   chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
diff --git a/nixos/tests/checkmk-agent.nix b/nixos/tests/checkmk-agent.nix
new file mode 100644
index 000000000000..b0bb1dd69b64
--- /dev/null
+++ b/nixos/tests/checkmk-agent.nix
@@ -0,0 +1,17 @@
+{ pkgs, ... }:
+{
+  name = "checkmk-agent";
+  meta.maintainers = with pkgs.lib.maintainers; [ weriomat ];
+  nodes.server =
+    { config, ... }:
+    {
+      services.checkmk-agent.enable = true;
+      environment.systemPackages = [ config.services.checkmk-agent.package ];
+    };
+  testScript = ''
+    start_all()
+    assert "inoperational" not in server.succeed("cmk-agent-ctl status")
+    dump = server.succeed("cmk-agent-ctl dump")
+    assert "<<<check_mk>>>" in dump, "dump output is missing <<<check_mk>>> marker"
+  '';
+}
diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
index 64f1261acc78..f4ec99ff88ef 100644
--- a/pkgs/by-name/ch/checkmk-agent/package.nix
+++ b/pkgs/by-name/ch/checkmk-agent/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   callPackage,
+  nixosTests,
 
   # Derivations for `plugins`:
   # All executables in PLUGINSDIR will simply be executed and their
@@ -290,5 +291,9 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) checkmk-agent;
+  };
+
   inherit (cmk-agent-ctl) meta;
 }
