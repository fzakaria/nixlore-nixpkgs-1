From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/systemd: enable {nsresourced,mountfsd}
Date: Tue, 06 May 2025 18:56:24 +0000
Message-ID: <404715.patch.d2d65489c5e6@nixpkgs.nixlore.dev>
In-Reply-To: <404715@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715/commits/d2d65489c5e6b062afd697ef063d6aaacbc27cc2
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This conditionally enables the nsresourced and mountfsd services, which are used to enable rootless systemd-nspawn containers.
---
 nixos/modules/system/boot/systemd.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6ac7ff073e78..8afc7ee2b66d 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -200,6 +200,14 @@ let
       "dbus-org.freedesktop.portable1.service"
       "systemd-portabled.service"
     ]
+    ++ optionals cfg.package.withNsresourced [
+      "systemd-nsresourced.service"
+      "systemd-nsresourced.socket"
+    ]
+    ++ optionals cfg.package.withMountfsd [
+      "systemd-mountfsd.service"
+      "systemd-mountfsd.socket"
+    ]
     ++ [
       "systemd-exit.service"
       "systemd-update-done.service"
