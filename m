From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/tests/ssh3: init
Date: Sat, 16 Dec 2023 11:33:25 +0000
Message-ID: <274704.patch.199664340e1a@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/199664340e1a0b3d1b5a2903d2f8e34962671f28
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   1 +
 nixos/tests/ssh3.nix      | 107 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 nixos/tests/ssh3.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6b5ee429f9a2..f1c72d9c8ed4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -687,6 +687,7 @@ in {
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix {};
   opensnitch = handleTest ./opensnitch.nix {};
   openssh = handleTest ./openssh.nix {};
+  ssh3 = handleTest ./ssh3.nix {};
   octoprint = handleTest ./octoprint.nix {};
   openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).metadata or {};
   openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).userdata or {};
diff --git a/nixos/tests/ssh3.nix b/nixos/tests/ssh3.nix
new file mode 100644
index 000000000000..6c82c3709630
--- /dev/null
+++ b/nixos/tests/ssh3.nix
@@ -0,0 +1,107 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilPrivateKey snakeOilPublicKey;
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+in {
+  name = "ssh3";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ raitobezarius ];
+  };
+
+  nodes = {
+    server =
+      { config, nodes, ... }:
+
+      {
+        networking = {
+          interfaces.eth1.ipv4.addresses = [
+            {
+              address = "192.168.2.101"; prefixLength = 24;
+            }
+          ];
+          firewall.allowedUDPPorts = [ 443 ];
+          domain = certs.domain;
+          extraHosts = ''
+            192.168.2.101 acme.test
+          '';
+        };
+        services.ssh3-server = {
+          enable = true;
+          domain = certs.domain;
+          certificate = {
+            publicKeyPath = certs."${certs.domain}".cert;
+            privateKeyPath = certs."${certs.domain}".key;
+          };
+          listenAddresses = [
+            {
+              addr = "0.0.0.0";
+              port = 443;
+            }
+          ];
+          # Ideally, should be quite random?
+          urlPath = "/ssh3-test";
+        };
+        security.pam.services.sshd.limits =
+          [ { domain = "*"; item = "memlock"; type = "-"; value = 1024; } ];
+        users.users.root.openssh.authorizedKeys.keys = [
+          snakeOilPublicKey
+        ];
+        security.pki.certificates = [
+          (builtins.readFile certs.ca.cert)
+        ];
+      };
+
+    client =
+      { nodes, ... }: {
+        networking.extraHosts = ''
+          192.168.2.101 acme.test
+        '';
+        networking.interfaces.eth1 = {
+          ipv4.addresses = [
+            { address = "192.168.2.201"; prefixLength = 24; }
+          ];
+        };
+        security.pki.certificates = [
+          (builtins.readFile certs.ca.cert)
+        ];
+        environment.systemPackages = [ pkgs.ssh3 ];
+      };
+
+  };
+
+  # TODO: test if you generate a certificate from the CA, whether it's accepted or not.
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("ssh3-server", timeout=30)
+
+    with subtest("manual-authkey"):
+        client.succeed("mkdir -m 700 /root/.ssh")
+        client.succeed(
+            '${pkgs.openssh}/bin/ssh-keygen -t ed25519 -f /root/.ssh/id_ed25519 -N ""'
+        )
+        public_key = client.succeed(
+            "${pkgs.openssh}/bin/ssh-keygen -y -f /root/.ssh/id_ed25519"
+        )
+        public_key = public_key.strip()
+        client.succeed("chmod 600 /root/.ssh/id_ed25519")
+
+        server.succeed("mkdir -m 700 /root/.ssh")
+        server.succeed("echo '{}' > /root/.ssh/authorized_keys".format(public_key))
+
+        client.wait_for_unit("network.target")
+        # Do not let the process read from stdin under any circumstance
+        # otherwise, the kernel will send a SIGTTIN to it and the process will block on read(/dev/hvc0, ⋅).
+        client.succeed(
+            "(setsid ssh3 -v -privkey /root/.ssh/id_ed25519 root@acme.test/ssh3-test 'exit') </dev/null | cat >&2",
+            timeout=60
+        )
+        # The program cannot even handle this.
+        # client.succeed(
+        #     "echo "" | (setsid ssh3 -v -privkey /root/.ssh/id_ed25519 -v root@acme.test/ssh3-test 'ulimit -l && exit') | grep 1024",
+        #     timeout=60
+        # )
+  '';
+})
