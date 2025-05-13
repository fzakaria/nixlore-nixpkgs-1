From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Tue, 13 May 2025 14:56:20 +0000
Message-ID: <406765.patch.f66c4ad65f0c@nixpkgs.nixlore.dev>
In-Reply-To: <406765@nixpkgs.nixlore.dev>
References: <406765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406765/commits/f66c4ad65f0c573033851a0776cc27380d5c7271
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/x11.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index b79cedb864de..3d4b2fb71105 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -14,4 +14,9 @@
   # Don't use a desktop manager.
   services.displayManager.defaultSession = lib.mkDefault "none+icewm";
   services.xserver.windowManager.icewm.enable = true;
+
+  # Help with OCR
+  environment.etc."icewm/theme".text = ''
+    Theme="gtk2/default.theme"
+  '';
 }
