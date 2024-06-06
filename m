From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/perlless: fix perl showing up!
Date: Thu, 06 Jun 2024 03:26:58 +0000
Message-ID: <317623.patch.6f1f3c810dc1@nixpkgs.nixlore.dev>
In-Reply-To: <317623@nixpkgs.nixlore.dev>
References: <317623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317623/commits/6f1f3c810dc147ae3dfa07265f3ed6e27b2c3ff0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install-grub script is perl, so the perlless profile should disable
it by default.
---
 nixos/modules/profiles/perlless.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index f75c2f558b94..6257589ef9eb 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -23,6 +23,7 @@
   programs.less.lessopen = lib.mkDefault null;
   programs.command-not-found.enable = lib.mkDefault false;
   boot.enableContainers = lib.mkDefault false;
+  boot.loader.grub.enable = lib.mkDefault false;
   environment.defaultPackages = lib.mkDefault [ ];
   documentation.info.enable = lib.mkDefault false;
 
