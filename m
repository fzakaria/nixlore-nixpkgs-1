From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/perlless: correct documented warning
Date: Fri, 19 Jul 2024 19:49:59 +0000
Message-ID: <328513.patch.750663add93e@nixpkgs.nixlore.dev>
In-Reply-To: <328513@nixpkgs.nixlore.dev>
References: <328513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328513/commits/750663add93ee940997467ba77fbf815082842e6
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/perlless.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index 6257589ef9eb..f34c3d2d210b 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -1,8 +1,4 @@
-# WARNING: If you enable this profile, you will NOT be able to switch to a new
-# configuration and thus you will not be able to rebuild your system with
-# nixos-rebuild!
-
-{ lib, ... }:
+{ lib, pkgs, ... }:
 
 {
 
@@ -31,4 +27,8 @@
   # string "perl".
   system.forbiddenDependenciesRegexes = ["perl"];
 
+  # Re-add nixos-rebuild to the systemPackages that was removed by the
+  # `system.disableInstallerTools` option.
+  environment.systemPackages = [pkgs.nixos-rebuild];
+
 }
