From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/ec2: drop
Date: Wed, 22 Nov 2023 16:58:12 +0000
Message-ID: <269240.patch.e86c6f7dd979@nixpkgs.nixlore.dev>
In-Reply-To: <269240@nixpkgs.nixlore.dev>
References: <269240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269240/commits/e86c6f7dd9796320580e24a4f500a6a21d425a69
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test has been marked as broken for a long time,
it seems that no one is really owning it and this is a waste of our resources.

Feel free to revert and add yourself as a maintainer
if you care about this.
---
 nixos/tests/all-tests.nix |   2 -
 nixos/tests/ec2.nix       | 156 --------------------------------------
 2 files changed, 158 deletions(-)
 delete mode 100644 nixos/tests/ec2.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 44e99203856d..7e8981e4c487 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -255,8 +255,6 @@ in {
   drbd = handleTest ./drbd.nix {};
   earlyoom = handleTestOn ["x86_64-linux"] ./earlyoom.nix {};
   early-mount-options = handleTest ./early-mount-options.nix {};
-  ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
-  ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
   ecryptfs = handleTest ./ecryptfs.nix {};
   fscrypt = handleTest ./fscrypt.nix {};
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
deleted file mode 100644
index e649761d029d..000000000000
--- a/nixos/tests/ec2.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{ system ? builtins.currentSystem,
-  config ? {},
-  pkgs ? import ../.. { inherit system config; }
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-
-with import common/ec2.nix { inherit makeTest pkgs; };
-
-let
-  imageCfg = (import ../lib/eval-config.nix {
-    inherit system;
-    modules = [
-      ../maintainers/scripts/ec2/amazon-image.nix
-      ../modules/testing/test-instrumentation.nix
-      ../modules/profiles/qemu-guest.nix
-      {
-        # Hack to make the partition resizing work in QEMU.
-        boot.initrd.postDeviceCommands = mkBefore ''
-          ln -s vda /dev/xvda
-          ln -s vda1 /dev/xvda1
-        '';
-
-        # In a NixOS test the serial console is occupied by the "backdoor"
-        # (see testing/test-instrumentation.nix) and is incompatible with
-        # the configuration in virtualisation/amazon-image.nix.
-        systemd.services."serial-getty@ttyS0".enable = mkForce false;
-
-        # Needed by nixos-rebuild due to the lack of network
-        # access. Determined by trial and error.
-        system.extraDependencies = with pkgs; ( [
-          # Needed for a nixos-rebuild.
-          busybox
-          cloud-utils
-          desktop-file-utils
-          libxslt.bin
-          mkinitcpio-nfs-utils
-          stdenv
-          stdenvNoCC
-          texinfo
-          unionfs-fuse
-          xorg.lndir
-
-          # These are used in the configure-from-userdata tests
-          # for EC2. Httpd and valgrind are requested by the
-          # configuration.
-          apacheHttpd
-          apacheHttpd.doc
-          apacheHttpd.man
-          valgrind.doc
-        ]);
-      }
-    ];
-  }).config;
-  image = "${imageCfg.system.build.amazonImage}/${imageCfg.amazonImage.name}.vhd";
-
-  sshKeys = import ./ssh-keys.nix pkgs;
-  snakeOilPrivateKey = sshKeys.snakeOilPrivateKey.text;
-  snakeOilPrivateKeyFile = pkgs.writeText "private-key" snakeOilPrivateKey;
-  snakeOilPublicKey = sshKeys.snakeOilPublicKey;
-
-in {
-  boot-ec2-nixops = makeEc2Test {
-    name         = "nixops-userdata";
-    inherit image;
-    sshPublicKey = snakeOilPublicKey; # That's right folks! My user's key is also the host key!
-
-    userData = ''
-      SSH_HOST_ED25519_KEY_PUB:${snakeOilPublicKey}
-      SSH_HOST_ED25519_KEY:${replaceStrings ["\n"] ["|"] snakeOilPrivateKey}
-    '';
-    script = ''
-      machine.start()
-      machine.wait_for_file("/etc/ec2-metadata/user-data")
-      machine.wait_for_unit("sshd.service")
-
-      machine.succeed("grep unknown /etc/ec2-metadata/ami-manifest-path")
-
-      # We have no keys configured on the client side yet, so this should fail
-      machine.fail("ssh -o BatchMode=yes localhost exit")
-
-      # Let's install our client private key
-      machine.succeed("mkdir -p ~/.ssh")
-
-      machine.copy_from_host_via_shell(
-          "${snakeOilPrivateKeyFile}", "~/.ssh/id_ed25519"
-      )
-      machine.succeed("chmod 600 ~/.ssh/id_ed25519")
-
-      # We haven't configured the host key yet, so this should still fail
-      machine.fail("ssh -o BatchMode=yes localhost exit")
-
-      # Add the host key; ssh should finally succeed
-      machine.succeed(
-          "echo localhost,127.0.0.1 ${snakeOilPublicKey} > ~/.ssh/known_hosts"
-      )
-      machine.succeed("ssh -o BatchMode=yes localhost exit")
-
-      # Test whether the root disk was resized.
-      blocks, block_size = map(int, machine.succeed("stat -c %b:%S -f /").split(":"))
-      GB = 1024 ** 3
-      assert 9.7 * GB <= blocks * block_size <= 10 * GB
-
-      # Just to make sure resizing is idempotent.
-      machine.shutdown()
-      machine.start()
-      machine.wait_for_file("/etc/ec2-metadata/user-data")
-    '';
-  };
-
-  boot-ec2-config = makeEc2Test {
-    name         = "config-userdata";
-    meta.broken = true; # amazon-init wants to download from the internet while building the system
-    inherit image;
-    sshPublicKey = snakeOilPublicKey;
-
-    # ### https://nixos.org/channels/nixos-unstable nixos
-    userData = ''
-      { pkgs, ... }:
-
-      {
-        imports = [
-          <nixpkgs/nixos/modules/virtualisation/amazon-image.nix>
-          <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
-          <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
-        ];
-        environment.etc.testFile = {
-          text = "whoa";
-        };
-
-        networking.hostName = "ec2-test-vm"; # required by services.httpd
-
-        services.httpd = {
-          enable = true;
-          adminAddr = "test@example.org";
-          virtualHosts.localhost.documentRoot = "''${pkgs.valgrind.doc}/share/doc/valgrind/html";
-        };
-        networking.firewall.allowedTCPPorts = [ 80 ];
-      }
-    '';
-    script = ''
-      machine.start()
-
-      # amazon-init must succeed. if it fails, make the test fail
-      # immediately instead of timing out in wait_for_file.
-      machine.wait_for_unit("amazon-init.service")
-
-      machine.wait_for_file("/etc/testFile")
-      assert "whoa" in machine.succeed("cat /etc/testFile")
-
-      machine.wait_for_unit("httpd.service")
-      assert "Valgrind" in machine.succeed("curl http://localhost")
-    '';
-  };
-}
