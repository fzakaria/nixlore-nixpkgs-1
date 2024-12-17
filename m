From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] linux/common-config: add missing items for aarch64
Date: Tue, 17 Dec 2024 21:40:09 +0000
Message-ID: <366004.patch.1af3b58ddcc8@nixpkgs.nixlore.dev>
In-Reply-To: <366004@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004/commits/1af3b58ddcc86ccd37135e71e088d056074dd371
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86, these get implictly defined, presumably through dependencies,
defconfig, etc.  On aarch64, they did not, which generated warnings
for the options now immediately following them in our config which
depended on them.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 08b8456bf6e6..2f8077fbb434 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -106,6 +106,7 @@ let
       {
         CPU_FREQ_DEFAULT_GOV_SCHEDUTIL = yes;
         CPU_FREQ_GOV_SCHEDUTIL = yes;
+        PM_DEBUG = yes;
         PM_ADVANCED_DEBUG = yes;
         PM_WAKELOCKS = yes;
         POWERCAP = yes;
@@ -282,6 +283,7 @@ let
         CGROUP_BPF = option yes;
         CGROUP_NET_PRIO = yes; # Required by systemd
         IP_ROUTE_VERBOSE = yes;
+        IP_MROUTE = yes;
         IP_MROUTE_MULTIPLE_TABLES = yes;
         IP_MULTICAST = yes;
         IP_MULTIPLE_TABLES = yes;
@@ -1037,6 +1039,7 @@ let
         DRAGONRISE_FF = yes;
         GREENASIA_FF = yes;
         HOLTEK_FF = yes;
+        INPUT_JOYSTICK = yes;
         JOYSTICK_PSXPAD_SPI_FF = yes;
         LOGIG940_FF = yes;
         NINTENDO_FF = whenAtLeast "5.16" yes;
