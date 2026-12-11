From: "Leonard Hecker" <leonard@hecker.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: make rebootWindow lower bound inclusive
Date: Fri, 11 Dec 2026 23:18:54 +0000
Message-ID: <601082.patch.aad3b6ab4618@nixpkgs.nixlore.dev>
In-Reply-To: <601082@nixpkgs.nixlore.dev>
References: <601082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601082/commits/aad3b6ab461825802870fe7684d7a27449fc3db4
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a60fa6732406..c80026bfacd2 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -288,7 +288,7 @@ in
               upper="${cfg.rebootWindow.upper}"
 
               if [[ "''${lower}" < "''${upper}" ]]; then
-                if [[ "''${current_time}" > "''${lower}" ]] && \
+                if [[ ! "''${current_time}" < "''${lower}" ]] && \
                    [[ "''${current_time}" < "''${upper}" ]]; then
                   do_reboot="true"
                 else
@@ -296,9 +296,9 @@ in
                 fi
               else
                 # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
-                # we want to reboot if cur > 23h or cur < 6h
+                # we want to reboot if cur >= 23h or cur < 6h
                 if [[ "''${current_time}" < "''${upper}" ]] || \
-                   [[ "''${current_time}" > "''${lower}" ]]; then
+                   [[ ! "''${current_time}" < "''${lower}" ]]; then
                   do_reboot="true"
                 else
                   do_reboot="false"
