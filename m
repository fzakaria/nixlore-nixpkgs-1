From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add a module to the NixOS integration test module system that sets up everything for macOS
Date: Tue, 17 Oct 2023 19:06:09 +0000
Message-ID: <261694.patch.6c4c32cf9083@nixpkgs.nixlore.dev>
In-Reply-To: <261694@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694/commits/6c4c32cf90833732db36fad28cca18367bd5c6aa
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/default.nix    |  1 +
 nixos/lib/testing/macos-host.nix | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/lib/testing/macos-host.nix

diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index a89f734b1e64..62e0fea8af6f 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -14,6 +14,7 @@ let
     ./legacy.nix
     ./meta.nix
     ./name.nix
+    ./macos-host.nix
     ./network.nix
     ./nodes.nix
     ./pkgs.nix
diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
new file mode 100644
index 000000000000..5cb9169b0bd7
--- /dev/null
+++ b/nixos/lib/testing/macos-host.nix
@@ -0,0 +1,19 @@
+{ config, lib, hostPkgs, ... }:
+
+{
+  config = lib.mkIf hostPkgs.stdenv.hostPlatform.isDarwin {
+    defaults = {
+      virtualisation.host.pkgs = hostPkgs;
+
+      # On non-darwin, mounting the whole nix store from the host is the default because
+      # this generally makes rebuilds of the VMs faster and the VMs smaller, while reducing
+      # disk I/O.
+      # However, on macOS it currently leads to many crashing guest processes.
+      virtualisation.useNixStoreImage = true;
+      # Without this, the store image uses "raw" instead of "qcow2" and
+      # that throws some errors on macOS on startup of the VM
+      # TODO: remove when `raw` errors are fixed.
+      virtualisation.writableStore = true;
+    };
+  };
+}
