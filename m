From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] Remove `macos-host.nix`
Date: Sat, 20 Jan 2024 19:31:18 +0000
Message-ID: <282401.patch.08702014a400@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/08702014a400b230c3a21303afd730174e77d306
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my local testing these options seem unnecessary and the VM
runs fine without them being set.  I originally cargo-culted these
from #261694 but they don't seem necessary.
---
 nixos/lib/testing/default.nix    |  1 -
 nixos/lib/testing/macos-host.nix | 18 ------------------
 2 files changed, 19 deletions(-)
 delete mode 100644 nixos/lib/testing/macos-host.nix

diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 62e0fea8af6f..a89f734b1e64 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -14,7 +14,6 @@ let
     ./legacy.nix
     ./meta.nix
     ./name.nix
-    ./macos-host.nix
     ./network.nix
     ./nodes.nix
     ./pkgs.nix
diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
deleted file mode 100644
index 14aafa4f61ee..000000000000
--- a/nixos/lib/testing/macos-host.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ config, lib, hostPkgs, ... }:
-
-{
-  config = lib.mkIf hostPkgs.stdenv.hostPlatform.isDarwin {
-    defaults = {
-      # On non-darwin, mounting the whole nix store from the host is the default because
-      # this generally makes rebuilds of the VMs faster and the VMs smaller, while reducing
-      # disk I/O.
-      # However, on macOS it currently leads to many crashing guest processes.
-      virtualisation.useNixStoreImage = true;
-
-      # Without this, the store image uses "raw" instead of "qcow2" and
-      # that throws some errors on macOS on startup of the VM
-      # TODO: remove when `raw` errors are fixed.
-      virtualisation.writableStore = true;
-    };
-  };
-}
