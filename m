From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-combined: make ZFS installer on fully supported architectures a channel blocker
Date: Mon, 23 Oct 2023 16:47:56 +0000
Message-ID: <262977.patch.31e84a7eeaf7@nixpkgs.nixlore.dev>
In-Reply-To: <262977@nixpkgs.nixlore.dev>
References: <262977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262977/commits/31e84a7eeaf7793fee6b33d22dfe342294106f62
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This re-enables the ZFS installer as a channel blocker
for fully supported architectures as the ZFS maintainers do support
aarch64-linux and x86_64-linux for at least one Linux kernel, not necessarily
the last one and ideally a non-EOL one.
---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9fceafdd271d..a6ae0d55aca1 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -99,6 +99,7 @@ in rec {
         (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
         (onSystems ["x86_64-linux"] "nixos.tests.nixos-rebuild-install-bootloader")
         (onSystems ["x86_64-linux"] "nixos.tests.nixos-rebuild-specialisations")
+        (onFullSupported "nixos.tests.zfs.installer")
         (onFullSupported "nixos.tests.ipv6")
         (onFullSupported "nixos.tests.keymap.azerty")
         (onFullSupported "nixos.tests.keymap.colemak")
