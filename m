From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests/limine: add initrdSecrets test
Date: Thu, 03 Dec 2026 09:45:23 +0000
Message-ID: <597007.patch.b8e21abeccac@nixpkgs.nixlore.dev>
In-Reply-To: <597007@nixpkgs.nixlore.dev>
References: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007/commits/b8e21abeccacc80c4fd8c13154ce3ad186b75777
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 nixos/tests/limine/default.nix        |  1 +
 nixos/tests/limine/initrd-secrets.nix | 40 +++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/tests/limine/initrd-secrets.nix

diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 4cfb3fed51e8..085c41597f67 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -8,6 +8,7 @@ let
     bios = ./bios.nix;
     checksum = ./checksum.nix;
     devicetree = ./devicetree.nix;
+    initrdSecrets = ./initrd-secrets.nix;
     secureBoot = ./secure-boot.nix;
     specialisations = ./specialisations.nix;
     stableEntry = ./stable-entry.nix;
diff --git a/nixos/tests/limine/initrd-secrets.nix b/nixos/tests/limine/initrd-secrets.nix
new file mode 100644
index 000000000000..d3afe79b707d
--- /dev/null
+++ b/nixos/tests/limine/initrd-secrets.nix
@@ -0,0 +1,40 @@
+{ pkgs, ... }:
+{
+  name = "initrdSecrets";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.timeout = 0;
+
+      # Outside the store, so that the test can change it.
+      boot.initrd.secrets."/secret" = "/var/lib/secret";
+    };
+
+  testScript = ''
+    import re
+
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    for content in ["old", "new"]:
+        with subtest(f"Installs the initrd secrets containing {content}"):
+            machine.succeed(f"echo {content} > /var/lib/secret")
+            machine.succeed("/run/current-system/bin/switch-to-configuration boot")
+            conf = machine.succeed("cat /boot/limine/limine.conf")
+            references = set(re.findall(r"boot\(\):(/limine/kernels/\S+-secrets)#(\w+)", conf))
+            assert len(references) == 1, conf
+            [(path, checksum)] = references
+            assert machine.succeed(f"b2sum /boot{path}").split()[0] == checksum
+            installed = machine.succeed("ls /boot/limine/kernels | grep -c secrets")
+            assert installed.strip() == "1", installed
+  '';
+}
