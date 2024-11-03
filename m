From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't run hwclock if /etc/ is not writable
Date: Sun, 03 Nov 2024 09:44:32 +0000
Message-ID: <353320.patch.114ef67cbb6b@nixpkgs.nixlore.dev>
In-Reply-To: <353320@nixpkgs.nixlore.dev>
References: <353320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353320/commits/114ef67cbb6ba6db805eadfc55ac8225ed4b7f6e
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/shutdown.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/shutdown.nix b/nixos/modules/system/boot/shutdown.nix
index 8cda7b3aabe8..3f25dca0cbf9 100644
--- a/nixos/modules/system/boot/shutdown.nix
+++ b/nixos/modules/system/boot/shutdown.nix
@@ -14,6 +14,7 @@ with lib;
       unitConfig = {
         DefaultDependencies = false;
         ConditionPathExists = "/dev/rtc";
+        ConditionPathIsReadWrite = "/etc/";
       };
 
       serviceConfig = {
