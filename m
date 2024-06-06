From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/perlless: enable switch-to-configuration-ng for perlless profile
Date: Thu, 06 Jun 2024 03:26:55 +0000
Message-ID: <317623.patch.a7e1ea970b92@nixpkgs.nixlore.dev>
In-Reply-To: <317623@nixpkgs.nixlore.dev>
References: <317623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317623/commits/a7e1ea970b92794c98c3a40c331144fc61bd7aff
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The switch-to-configuration-ng program provides a perl-free way of
switching nixos systems, we can use it for the perlless profile.
---
 nixos/modules/profiles/perlless.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index 010e4f8f2a28..f75c2f558b94 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -6,10 +6,12 @@
 
 {
 
-  # Disable switching to a new configuration. This is not a necessary
-  # limitation of a perlless system but just a current one. In the future,
-  # perlless switching might be possible.
-  system.switch.enable = lib.mkDefault false;
+  # switch-to-configuration-ng reimplements switch-to-configuration, but
+  # without perl.
+  system.switch = lib.mkDefault {
+    enable = false;
+    enableNg = true;
+  };
 
   # Remove perl from activation
   boot.initrd.systemd.enable = lib.mkDefault true;
