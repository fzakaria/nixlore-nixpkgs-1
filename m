From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.github-runner: migrate to runTest
Date: Fri, 04 Apr 2025 22:03:14 +0000
Message-ID: <396133.patch.754a229d74ed@nixpkgs.nixlore.dev>
In-Reply-To: <396133@nixpkgs.nixlore.dev>
References: <396133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396133/commits/754a229d74ed1e201b9715ed49967162ba489145
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix     |  2 +-
 nixos/tests/github-runner.nix | 82 +++++++++++++++++------------------
 2 files changed, 41 insertions(+), 43 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b932dd0f6cf0..541d31e82599 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -516,7 +516,7 @@ in
   ghostunnel = handleTest ./ghostunnel.nix { };
   gitdaemon = handleTest ./gitdaemon.nix { };
   gitea = handleTest ./gitea.nix { giteaPackage = pkgs.gitea; };
-  github-runner = handleTest ./github-runner.nix { };
+  github-runner = runTest ./github-runner.nix;
   gitlab = runTest ./gitlab.nix;
   gitolite = handleTest ./gitolite.nix { };
   gitolite-fcgiwrap = handleTest ./gitolite-fcgiwrap.nix { };
diff --git a/nixos/tests/github-runner.nix b/nixos/tests/github-runner.nix
index ffc0dbcc374b..847da352ca6c 100644
--- a/nixos/tests/github-runner.nix
+++ b/nixos/tests/github-runner.nix
@@ -1,49 +1,47 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "github-runner";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ veehaitch ];
-    };
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.github-runners.test = {
-          enable = true;
-          url = "https://github.com/yaxitech";
-          tokenFile = builtins.toFile "github-runner.token" "not-so-secret";
-        };
-
-        services.github-runners.test-disabled = {
-          enable = false;
-          url = "https://github.com/yaxitech";
-          tokenFile = builtins.toFile "github-runner.token" "not-so-secret";
-        };
-
-        systemd.services.dummy-github-com = {
-          wantedBy = [ "multi-user.target" ];
-          before = [ "github-runner-test.service" ];
-          script = "${pkgs.netcat}/bin/nc -Fl 443 | true && touch /tmp/registration-connect";
-        };
-        networking.hosts."127.0.0.1" = [ "api.github.com" ];
+{ pkgs, ... }:
+{
+  name = "github-runner";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ veehaitch ];
+  };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.github-runners.test = {
+        enable = true;
+        url = "https://github.com/yaxitech";
+        tokenFile = builtins.toFile "github-runner.token" "not-so-secret";
+      };
+
+      services.github-runners.test-disabled = {
+        enable = false;
+        url = "https://github.com/yaxitech";
+        tokenFile = builtins.toFile "github-runner.token" "not-so-secret";
       };
 
-    testScript = ''
-      start_all()
+      systemd.services.dummy-github-com = {
+        wantedBy = [ "multi-user.target" ];
+        before = [ "github-runner-test.service" ];
+        script = "${pkgs.netcat}/bin/nc -Fl 443 | true && touch /tmp/registration-connect";
+      };
+      networking.hosts."127.0.0.1" = [ "api.github.com" ];
+    };
+
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("dummy-github-com")
+    machine.wait_for_unit("dummy-github-com")
 
-      try:
-        machine.wait_for_unit("github-runner-test")
-      except Exception:
-        pass
+    try:
+      machine.wait_for_unit("github-runner-test")
+    except Exception:
+      pass
 
-      out = machine.succeed("journalctl -u github-runner-test")
-      assert "Self-hosted runner registration" in out, "did not read runner registration header"
+    out = machine.succeed("journalctl -u github-runner-test")
+    assert "Self-hosted runner registration" in out, "did not read runner registration header"
 
-      machine.wait_until_succeeds("test -f /tmp/registration-connect")
+    machine.wait_until_succeeds("test -f /tmp/registration-connect")
 
-      machine.fail("systemctl list-unit-files | grep test-disabled")
-    '';
-  }
-)
+    machine.fail("systemctl list-unit-files | grep test-disabled")
+  '';
+}
