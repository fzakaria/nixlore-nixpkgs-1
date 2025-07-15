From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/msmtp: add package option
Date: Tue, 15 Jul 2025 18:42:30 +0000
Message-ID: <425532.patch.22665bce7a43@nixpkgs.nixlore.dev>
In-Reply-To: <425532@nixpkgs.nixlore.dev>
References: <425532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425532/commits/22665bce7a43d5a57c38b34b495bba74d9d7675c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/msmtp.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/msmtp.nix b/nixos/modules/programs/msmtp.nix
index 11faf345388e..258f0ddabe41 100644
--- a/nixos/modules/programs/msmtp.nix
+++ b/nixos/modules/programs/msmtp.nix
@@ -16,6 +16,8 @@ in
     programs.msmtp = {
       enable = lib.mkEnableOption "msmtp - an SMTP client";
 
+      package = lib.mkPackageOption pkgs "msmtp" { };
+
       setSendmail = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -75,11 +77,11 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.msmtp ];
+    environment.systemPackages = [ cfg.package ];
 
     services.mail.sendmailSetuidWrapper = lib.mkIf cfg.setSendmail {
       program = "sendmail";
-      source = "${pkgs.msmtp}/bin/sendmail";
+      source = "${cfg.package}/bin/sendmail";
       setuid = false;
       setgid = false;
       owner = "root";
