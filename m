From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos: Add meta.mainProgram to system.build.toplevel
Date: Wed, 30 Oct 2024 13:42:27 +0000
Message-ID: <352374.patch.9d78d5c3354b@nixpkgs.nixlore.dev>
In-Reply-To: <352374@nixpkgs.nixlore.dev>
References: <352374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352374/commits/9d78d5c3354b80288332fae5be81efc0133790fb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 1 +
 nixos/modules/system/activation/top-level.nix     | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 8123f2ca52e9..aadd6f7cd418 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -59,6 +59,7 @@
   - The `apply` script reduces the roundtrips required when performing a remote deployment with `nixos-rebuild switch --target-host HOST`.
   - Developers and power users can now update NixOS in a single call.
   - Alternative NixOS deployment methods have feature parity with `nixos-rebuild`, and NixOS can evolve all of its switching logic in one place.
+  - It is now possible to update a NixOS system locally with `nix run -- <config>.config.system.build.toplevel switch`, e.g. `nix run -- ~/config#nixosConfigurations.my-machine.config.system.build.toplevel switch`.
 
 - Support for mounting filesystems from block devices protected with [dm-verity](https://docs.kernel.org/admin-guide/device-mapper/verity.html)
   was added through the `boot.initrd.systemd.dmVerity` option.
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 902974d7778d..04def9eacdab 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -137,6 +137,8 @@ let
       name = topLevelName;
       position = __curPos;
       unsupported = false;
+    } // lib.optionalAttrs config.system.switch.enable {
+      mainProgram = "apply";
     };
   };
 
