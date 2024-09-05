From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/perlless: remove redundant `system.switch.enableNg`
Date: Thu, 05 Sep 2024 07:07:10 +0000
Message-ID: <339727.patch.866a8e220c20@nixpkgs.nixlore.dev>
In-Reply-To: <339727@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727/commits/866a8e220c20d46cfd25417dd2645de44464d5d2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now on by default.
---
 nixos/modules/profiles/perlless.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index cb98895743d5..c331a9088267 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -2,13 +2,6 @@
 
 {
 
-  # switch-to-configuration-ng reimplements switch-to-configuration, but
-  # without perl.
-  system.switch = lib.mkDefault {
-    enable = false;
-    enableNg = true;
-  };
-
   # Remove perl from activation
   boot.initrd.systemd.enable = lib.mkDefault true;
   system.etc.overlay.enable = lib.mkDefault true;
