From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <cnx@loang.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/maddy: add package option
Date: Sun, 06 Apr 2025 11:19:52 +0000
Message-ID: <396535.patch.baf2d3e27f4f@nixpkgs.nixlore.dev>
In-Reply-To: <396535@nixpkgs.nixlore.dev>
References: <396535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396535/commits/baf2d3e27f4f12b997d53579f17f6d8b885dd892
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/maddy.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
index 41d25eaf7885..b086f319c136 100644
--- a/nixos/modules/services/mail/maddy.nix
+++ b/nixos/modules/services/mail/maddy.nix
@@ -143,6 +143,8 @@ in
 
       enable = lib.mkEnableOption "Maddy, a free an open source mail server";
 
+      package = lib.mkPackageOption pkgs "maddy" { };
+
       user = lib.mkOption {
         default = "maddy";
         type = with lib.types; uniq str;
@@ -386,7 +388,7 @@ in
 
     systemd = {
 
-      packages = [ pkgs.maddy ];
+      packages = [ cfg.package ];
       services = {
         maddy = {
           serviceConfig = {
@@ -402,16 +404,16 @@ in
           script = ''
             ${lib.optionalString (cfg.ensureAccounts != [ ]) ''
               ${lib.concatMapStrings (account: ''
-                if ! ${pkgs.maddy}/bin/maddyctl imap-acct list | grep "${account}"; then
-                  ${pkgs.maddy}/bin/maddyctl imap-acct create ${account}
+                if ! ${cfg.package}/bin/maddyctl imap-acct list | grep "${account}"; then
+                  ${cfg.package}/bin/maddyctl imap-acct create ${account}
                 fi
               '') cfg.ensureAccounts}
             ''}
             ${lib.optionalString (cfg.ensureCredentials != { }) ''
               ${lib.concatStringsSep "\n" (
-                lib.mapAttrsToList (name: cfg: ''
-                  if ! ${pkgs.maddy}/bin/maddyctl creds list | grep "${name}"; then
-                    ${pkgs.maddy}/bin/maddyctl creds create --password $(cat ${lib.escapeShellArg cfg.passwordFile}) ${name}
+                lib.mapAttrsToList (name: credentials: ''
+                  if ! ${cfg.package}/bin/maddyctl creds list | grep "${name}"; then
+                    ${cfg.package}/bin/maddyctl creds create --password $(cat ${lib.escapeShellArg credentials.passwordFile}) ${name}
                   fi
                 '') cfg.ensureCredentials
               )}
@@ -486,7 +488,7 @@ in
     };
 
     environment.systemPackages = [
-      pkgs.maddy
+      cfg.package
     ];
   };
 }
