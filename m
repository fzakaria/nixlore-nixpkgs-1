From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/mautrix-signal: add package
Date: Sat, 19 Apr 2025 16:26:59 +0000
Message-ID: <400113.patch.2973f5b95762@nixpkgs.nixlore.dev>
In-Reply-To: <400113@nixpkgs.nixlore.dev>
References: <400113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400113/commits/2973f5b957627c589e2302fcd48d54032a5daad7
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-signal.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
index 9977011e0035..d66057d2115f 100644
--- a/nixos/modules/services/matrix/mautrix-signal.nix
+++ b/nixos/modules/services/matrix/mautrix-signal.nix
@@ -68,6 +68,8 @@ in
   options.services.mautrix-signal = {
     enable = lib.mkEnableOption "mautrix-signal, a Matrix-Signal puppeting bridge";
 
+    package = lib.mkPackageOption pkgs "mautrix-signal" { };
+
     settings = lib.mkOption {
       apply = lib.recursiveUpdate defaultConfig;
       type = settingsFormat.type;
@@ -206,7 +208,7 @@ in
 
         # generate the appservice's registration file if absent
         if [ ! -f '${registrationFile}' ]; then
-          ${pkgs.mautrix-signal}/bin/mautrix-signal \
+          ${cfg.package}/bin/mautrix-signal \
             --generate-registration \
             --config='${settingsFile}' \
             --registration='${registrationFile}'
@@ -234,7 +236,7 @@ in
         StateDirectory = baseNameOf dataDir;
         WorkingDirectory = dataDir;
         ExecStart = ''
-          ${pkgs.mautrix-signal}/bin/mautrix-signal \
+          ${cfg.package}/bin/mautrix-signal \
           --config='${settingsFile}' \
           --registration='${registrationFile}'
         '';
