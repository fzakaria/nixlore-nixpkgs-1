From: "Matthieu Barthel" <matthieu@imatt.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/postal: init tests
Date: Tue, 11 Mar 2025 09:41:43 +0000
Message-ID: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
In-Reply-To: <388939@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939/commits/0498f12d00105108aba197f4d44cc60c83d383db
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/postal.nix             | 73 ++++++++++++++++++++++++++++++
 pkgs/by-name/po/postal/package.nix |  1 +
 3 files changed, 75 insertions(+)
 create mode 100644 nixos/tests/postal.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7041a73ad458..ac56a19bd35e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1520,6 +1520,7 @@ in
   portmaster = runTest ./portmaster.nix;
   portunus = runTest ./portunus.nix;
   porxie = runTest ./porxie.nix;
+  postal = runTest ./postal.nix;
   postfix = handleTest ./postfix.nix { };
   postfix-raise-smtpd-tls-security-level =
     handleTest ./postfix-raise-smtpd-tls-security-level.nix
diff --git a/nixos/tests/postal.nix b/nixos/tests/postal.nix
new file mode 100644
index 000000000000..8b9582ce2e60
--- /dev/null
+++ b/nixos/tests/postal.nix
@@ -0,0 +1,73 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "postal";
+
+  meta = {
+    inherit (pkgs.postal.meta) maintainers;
+    platforms = lib.platforms.linux;
+  };
+
+  nodes = {
+    machine =
+      { ... }:
+      let
+        inherit (lib) mkIf mkForce;
+
+      in
+      {
+        virtualisation.memorySize = 1536;
+
+        services.postal = {
+          enable = true;
+          domain = "localhost";
+          nginx = { };
+          workers = 2;
+          settings = {
+            postal.web_protocol = "http";
+            smtp = {
+              username = "username";
+              from_address = "community@nixos.org";
+            };
+          };
+        };
+
+        # unit fails to start with systemd-notify on ofborg
+        systemd.services.postal-web.serviceConfig = mkIf (pkgs.stdenv.hostPlatform.isAarch64) {
+          Type = mkForce "simple";
+        };
+      };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("postal-smtp.service")
+    machine.wait_for_unit("postal-web.service")
+    machine.wait_for_unit("postal-worker@1.service")
+    machine.wait_for_unit("postal-worker@2.service")
+
+    machine.wait_for_open_port(9091)
+    machine.wait_for_open_port(33130)
+    machine.wait_for_open_port(33131)
+
+    machine.succeed("""
+      curl -sSf http://localhost/login | grep 'Welcome to Postal'
+    """)
+
+    machine.succeed("""
+      curl -sSf http://localhost:33130 | grep worker
+    """)
+
+    machine.succeed("""
+      curl -sSf http://localhost:33131 | grep worker
+    """)
+
+    machine.succeed("""
+      curl -sSf http://localhost:9091 | grep smtp
+    """)
+
+    # create a user using the cli
+    machine.succeed("""
+      printf "john.doe@nixos.org\\nJohn\\nDoe\\nPassw0rd!" | postal make-user
+    """)
+  '';
+}
diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
index 1538ebad8f34..4f9a54d85d11 100644
--- a/pkgs/by-name/po/postal/package.nix
+++ b/pkgs/by-name/po/postal/package.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
         "assets"
       ];
     };
+    tests.postal = nixosTests.postal;
   };
 
   meta = {
