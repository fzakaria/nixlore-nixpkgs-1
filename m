From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phpfpm: phpfpm.slice -> system-phpfpm.slice
Date: Sat, 21 Sep 2024 18:46:51 +0000
Message-ID: <343549.patch.6db362eeb353@nixpkgs.nixlore.dev>
In-Reply-To: <343549@nixpkgs.nixlore.dev>
References: <343549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343549/commits/6db362eeb3531e82209df18be7f884de5979603c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/phpfpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index ca77a0838f55..183e25cde15e 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -239,7 +239,7 @@ in {
       daemonize = false;
     };
 
-    systemd.slices.phpfpm = {
+    systemd.slices.system-phpfpm = {
       description = "PHP FastCGI Process manager pools slice";
     };
 
@@ -258,7 +258,7 @@ in {
           cfgFile = fpmCfgFile pool poolOpts;
           iniFile = phpIni poolOpts;
         in {
-          Slice = "phpfpm.slice";
+          Slice = "system-phpfpm.slice";
           PrivateDevices = true;
           PrivateTmp = true;
           ProtectSystem = "full";
