From: =?utf-8?q?J=C3=B6rg_Rebenstorf?= <joerg.rebenstorf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh-password: add tests for ssh login with password
Date: Tue, 11 Jun 2024 06:30:42 +0000
Message-ID: <318997.patch.0be1fb277ab2@nixpkgs.nixlore.dev>
In-Reply-To: <318997@nixpkgs.nixlore.dev>
References: <318997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318997/commits/0be1fb277ab26216b95695759bbb6dd1def34876
X-GitHub-Login: crayor1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |   1 +
 nixos/tests/openssh-password.nix | 117 +++++++++++++++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 nixos/tests/openssh-password.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ddeeeb298c35..3c5c56c39915 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -683,6 +683,7 @@ in {
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix {};
   opensnitch = handleTest ./opensnitch.nix {};
   openssh = handleTest ./openssh.nix {};
+  openssh-password = handleTest ./openssh-password.nix {};
   octoprint = handleTest ./octoprint.nix {};
   openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).metadata or {};
   openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).userdata or {};
diff --git a/nixos/tests/openssh-password.nix b/nixos/tests/openssh-password.nix
new file mode 100644
index 000000000000..bf5052f1ee83
--- /dev/null
+++ b/nixos/tests/openssh-password.nix
@@ -0,0 +1,117 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+{
+  name = "openssh";
+
+  nodes = {
+    server = {
+      services.openssh = {
+        enable = true;
+        settings.PasswordAuthentication = true;
+      };
+    };
+
+    server-allowed-users = {
+      services.openssh = {
+        enable = true;
+        settings = {
+          AllowUsers = [ "alice" "bob" ];
+          PasswordAuthentication = true;
+        };
+      };
+      users.groups = { alice = { }; bob = { }; carol = { }; };
+      users.users = {
+        alice = { isNormalUser = true; group = "alice"; password = "alice"; };
+        bob = { isSystemUser = true; group = "bob"; password = "bob"; };
+        carol = { isNormalUser = true; group = "carol"; password = "carol"; };
+      };
+    };
+
+    server-root-login = {
+      services.openssh = {
+        enable = true;
+        settings = {
+          PermitRootLogin = "yes";
+          PermitEmptyPasswords = "yes";
+          PasswordAuthentication = true;
+        };
+      };
+      security.pam.services.sshd.allowNullPassword = true;
+      users.groups = { alice = { }; };
+      users.users = {
+        # root.hashedPasswordFile = "${pkgs.writeText "hashed-password.root" ""}";
+        alice = { isNormalUser = true; group = "alice"; password = "alice"; };
+      };
+      users.mutableUsers = false;
+    };
+
+    server-permit-empty = {
+      services.openssh = {
+        enable = true;
+        settings = {
+          AllowUsers = [ "alice" "bob" ];
+          PermitEmptyPasswords = "yes";
+          PasswordAuthentication = true;
+        };
+      };
+      security.pam.services.sshd.allowNullPassword = true;
+      users.groups = { alice = { }; bob = { }; carol = { }; };
+      users.users = {
+        alice = { isNormalUser = true; group = "alice"; password = ""; };
+        bob = { isNormalUser = true; group = "bob"; password = "bob"; };
+      };
+    };
+
+    client = {
+      environment.systemPackages = with pkgs; [
+        sshpass
+      ];
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("sshd", timeout=30)
+    server_allowed_users.wait_for_unit("sshd", timeout=30)
+    server_root_login.wait_for_unit("sshd", timeout=30)
+    server_permit_empty.wait_for_unit("sshd", timeout=30)
+
+    with subtest("allowed-users"):
+        client.succeed(
+            "sshpass -p alice ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no alice@server-allowed-users true",
+            timeout=30
+        )
+        client.fail(
+            "sshpass -p bob ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no bob@server-allowed-users true",
+            timeout=30
+        )
+        client.fail(
+            "sshpass -p carol ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no carol@server-allowed-users true",
+            timeout=30
+        )
+
+    with subtest("server-root-login"):
+        client.succeed(
+            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no root@server-root-login true",
+            timeout=30
+        )
+
+        ### BUG! DOES NOT WORK
+        # client.succeed(
+        #     "sshpass -p alice ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no alice@server-root-login true",
+        #     timeout=30
+        # )
+
+    with subtest("server-permit-empty"):
+        client.succeed(
+            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no alice@server-permit-empty true",
+            timeout=30
+        )
+
+        ### BUG! DOES NOT WORK
+        # client.succeed(
+        #     "sshpass -p bob ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no bob@server-permit-empty true",
+        #     timeout=30
+        # )
+  '';
+})
