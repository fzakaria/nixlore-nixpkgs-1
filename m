From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux/common-config: enable AX25
Date: Thu, 26 Jun 2025 16:08:52 +0000
Message-ID: <420276.patch.ae4dffd28d96@nixpkgs.nixlore.dev>
In-Reply-To: <420276@nixpkgs.nixlore.dev>
References: <420276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420276/commits/ae4dffd28d96d8c0dd26783184b5a1b131cb1ee1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow dropping the linuxPackages_ham variant.  Fedora sets
these in their default kernel, so I don't anticipate any problem with
us doing the same.

Tested building linux_5_4, linux, and linux_latest on x86_64.

(cherry picked from commit d735743b3984a9b0a0808adab35ccc8c174bdd95)
---
 nixos/tests/ax25.nix                            | 2 --
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/ax25.nix b/nixos/tests/ax25.nix
index f1092d5de101..4e814e0ffce5 100644
--- a/nixos/tests/ax25.nix
+++ b/nixos/tests/ax25.nix
@@ -8,8 +8,6 @@ import ./make-test-python.nix (
     socatPort = 1234;
 
     createAX25Node = nodeId: {
-
-      boot.kernelPackages = pkgs.linuxPackages_ham;
       boot.kernelModules = [ "ax25" ];
 
       networking.firewall.allowedTCPPorts = [ socatPort ];
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 6b451dff2e8c..1e0890ba10d4 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -395,6 +395,10 @@ let
       # Enable debugfs for wireless drivers
       CFG80211_DEBUGFS = yes;
       MAC80211_DEBUGFS = yes;
+
+      # HAM radio
+      HAMRADIO = yes;
+      AX25 = module;
     }
     // lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
       # Not enabled by default, hides modules behind it
