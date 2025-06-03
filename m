From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: limit installer iso binary bootstraps
Date: Tue, 03 Jun 2025 09:29:35 +0000
Message-ID: <413539.patch.2b1c5f65e129@nixpkgs.nixlore.dev>
In-Reply-To: <413539@nixpkgs.nixlore.dev>
References: <413539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413539/commits/2b1c5f65e1295d65c4c734b48faf6b76544f4ddd
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limit the non-source-built dependencies to the list of known cases.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 35afdc3a3f76..52226f1fe81d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -863,6 +863,18 @@ in
       )
     ];
 
+    nixpkgs.config.allowNonSource = false;
+    nixpkgs.config.allowNonSourcePredicate =
+      pkg:
+      builtins.elem (lib.getName pkg) [
+        "cargo-bootstrap"
+        "go"
+        "rustc-bootstrap"
+        "rustc-bootstrap-wrapper"
+        "sof-firmware"
+        "temurin-bin"
+      ];
+
     # Don't build the GRUB menu builder script, since we don't need it
     # here and it causes a cyclic dependency.
     boot.loader.grub.enable = false;
