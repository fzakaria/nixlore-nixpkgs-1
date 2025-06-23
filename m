From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/test: init omnom
Date: Mon, 23 Jun 2025 07:21:29 +0000
Message-ID: <419183.patch.778cacb1dcf0@nixpkgs.nixlore.dev>
In-Reply-To: <419183@nixpkgs.nixlore.dev>
References: <419183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419183/commits/778cacb1dcf0cfc065d0d59ebe8024f12fa77de1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56c4e8b5b5754d96cfd81b858fd6abc9eb19c484)
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/omnom.nix             | 42 +++++++++++++++++++++++++++++++
 pkgs/by-name/om/omnom/package.nix |  3 +++
 3 files changed, 46 insertions(+)
 create mode 100644 nixos/tests/omnom.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0f00ec790eb6..d0c41e0e9629 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -974,6 +974,7 @@ in
   ollama-cuda = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-cuda.nix;
   ollama-rocm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-rocm.nix;
   ombi = handleTest ./ombi.nix { };
+  omnom = runTest ./omnom.nix;
   openarena = handleTest ./openarena.nix { };
   openbao = runTest ./openbao.nix;
   openldap = handleTest ./openldap.nix { };
diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
new file mode 100644
index 000000000000..4bfdbd679b39
--- /dev/null
+++ b/nixos/tests/omnom.nix
@@ -0,0 +1,42 @@
+{ lib, ... }:
+let
+  servicePort = 9090;
+in
+{
+  name = "Basic Omnom Test";
+  meta = {
+    maintainers = lib.teams.ngi.members;
+  };
+
+  nodes = {
+    server =
+      { config, lib, ... }:
+      {
+        services.omnom = {
+          enable = true;
+          openFirewall = true;
+
+          port = servicePort;
+
+          settings = {
+            app = {
+              disable_signup = false; # restrict CLI user-creation
+              results_per_page = 50;
+            };
+            server.address = "0.0.0.0:${toString servicePort}";
+          };
+        };
+      };
+  };
+
+  # TODO: take a snapshot
+  testScript =
+    { nodes, ... }:
+    # python
+    ''
+      server.start()
+      server.wait_for_unit("omnom.service")
+      server.wait_for_open_port(${toString servicePort})
+      server.succeed("curl -sf http://localhost:${toString servicePort}")
+    '';
+}
diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index d885a6601df9..841ece5afa5a 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   makeWrapper,
+  nixosTests,
 
   # for addons
   buildNpmPackage,
@@ -77,6 +78,8 @@ buildGoModule (finalAttrs: {
     cp config.yml_sample $out/share/examples/config.yml
   '';
 
+  passthru.tests = nixosTests.omnom;
+
   meta = {
     description = "A webpage bookmarking and snapshotting service";
     homepage = "https://github.com/asciimoo/omnom";
