From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Sun, 18 May 2025 17:09:19 +0000
Message-ID: <408446.patch.9ac24b33ed5d@nixpkgs.nixlore.dev>
In-Reply-To: <408446@nixpkgs.nixlore.dev>
References: <408446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408446/commits/9ac24b33ed5d1d84af2679cb46ed97ac40810f75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f66c4ad65f0c573033851a0776cc27380d5c7271)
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
