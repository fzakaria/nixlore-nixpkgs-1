From: "Moritz Vogel" <moritzv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ebusd: fix device access
Date: Wed, 11 Dec 2024 10:25:47 +0000
Message-ID: <364192.patch.1ed38edcc332@nixpkgs.nixlore.dev>
In-Reply-To: <364192@nixpkgs.nixlore.dev>
References: <364192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364192/commits/1ed38edcc3327f81b34b196a71fd87ac3093eb6b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c1feac497d4c8c9743cca5f7187515ff680a211)
---
 nixos/modules/services/home-automation/ebusd.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/home-automation/ebusd.nix b/nixos/modules/services/home-automation/ebusd.nix
index 83e095582d9c..24e421b0272e 100644
--- a/nixos/modules/services/home-automation/ebusd.nix
+++ b/nixos/modules/services/home-automation/ebusd.nix
@@ -156,7 +156,11 @@ in
 
   config =
     let
-      usesDev = hasPrefix "/" cfg.device;
+      usesDev = lib.any (prefix: lib.hasPrefix prefix cfg.device) [
+        "/"
+        "ens:/"
+        "enh:/"
+      ];
     in
     mkIf cfg.enable {
       systemd.services.ebusd = {
@@ -201,12 +205,14 @@ in
 
           # Hardening
           CapabilityBoundingSet = "";
-          DeviceAllow = optionals usesDev [ cfg.device ];
+          DeviceAllow = lib.optionals usesDev [
+            (lib.removePrefix "ens:" (lib.removePrefix "enh:" cfg.device))
+          ];
           DevicePolicy = "closed";
           LockPersonality = true;
           MemoryDenyWriteExecute = false;
           NoNewPrivileges = true;
-          PrivateDevices = usesDev;
+          PrivateDevices = !usesDev;
           PrivateUsers = true;
           PrivateTmp = true;
           ProtectClock = true;
