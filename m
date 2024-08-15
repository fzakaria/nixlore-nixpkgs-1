From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] tests/ayatana-indicators: Finalise for differences in ayatana vs lomiri indicators
Date: Thu, 15 Aug 2024 20:40:11 +0000
Message-ID: <334952.patch.95461ff6c68d@nixpkgs.nixlore.dev>
In-Reply-To: <334952@nixpkgs.nixlore.dev>
References: <334952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334952/commits/95461ff6c68da807d4fc6722e1cf83908738e8a8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ayatana-indicators.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index bec144d7671b..2d2a9f7167a7 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -80,12 +80,8 @@ in
     let
       runCommandOverServiceList = list: command: lib.strings.concatMapStringsSep "\n" command list;
 
-      runCommandOverAyatanaIndicators = runCommandOverServiceList (
-        builtins.filter (
-          service:
-          !(lib.strings.hasPrefix "lomiri" service || lib.strings.hasPrefix "telephony-service" service)
-        ) nodes.machine.systemd.user.targets."ayatana-indicators".wants
-      );
+      runCommandOverAyatanaIndicators = runCommandOverServiceList
+        nodes.machine.systemd.user.targets.ayatana-indicators.wants;
 
       runCommandOverLomiriIndicators = runCommandOverServiceList nodes.machine.systemd.user.targets.lomiri-indicators.wants;
     in
