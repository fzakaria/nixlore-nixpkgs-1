From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/speechd: avoid by default on headless systems
Date: Sat, 27 Jul 2024 15:41:40 +0000
Message-ID: <330440.patch.1e9b3c1af1e3@nixpkgs.nixlore.dev>
In-Reply-To: <330440@nixpkgs.nixlore.dev>
References: <330440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330440/commits/1e9b3c1af1e30618a267d0c2a8c7038696d6f71a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally this also fixes tests like nixosTests.installer.simple
/cc PR #329658
---
 nixos/modules/services/accessibility/speechd.nix  | 5 ++---
 nixos/modules/services/misc/graphical-desktop.nix | 2 ++
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
index 811535e8baf1..165be86346cc 100644
--- a/nixos/modules/services/accessibility/speechd.nix
+++ b/nixos/modules/services/accessibility/speechd.nix
@@ -16,9 +16,8 @@ in
 {
   options.services.speechd = {
     # FIXME: figure out how to deprecate this EXTREMELY CAREFULLY
-    enable = mkEnableOption "speech-dispatcher speech synthesizer daemon" // {
-      default = true;
-    };
+    # default guessed conservatively in ../misc/graphical-desktop.nix
+    enable = mkEnableOption "speech-dispatcher speech synthesizer daemon";
     package = mkPackageOption pkgs "speechd" { };
   };
 
diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index c8fe0d921c6a..246310195edc 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -42,6 +42,8 @@ in
 
     programs.gnupg.agent.pinentryPackage = lib.mkOverride 1100 pkgs.pinentry-gnome3;
 
+    services.speechd.enable = lib.mkDefault true;
+
     systemd.defaultUnit = lib.mkIf (xcfg.autorun || dmcfg.enable) "graphical.target";
 
     xdg = {
