From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tftpd: cleanup
Date: Mon, 04 Nov 2024 14:55:41 +0000
Message-ID: <353658.patch.22fea14d1197@nixpkgs.nixlore.dev>
In-Reply-To: <353658@nixpkgs.nixlore.dev>
References: <353658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353658/commits/22fea14d1197342935c1e95aee2e1886092f2e74
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tftpd.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/networking/tftpd.nix b/nixos/modules/services/networking/tftpd.nix
index 17ced3547d22..40fcf22611e9 100644
--- a/nixos/modules/services/networking/tftpd.nix
+++ b/nixos/modules/services/networking/tftpd.nix
@@ -6,11 +6,7 @@
 }:
 
 {
-
-  ###### interface
-
   options = {
-
     services.tftpd.enable = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -27,13 +23,9 @@
         Where the tftp server files are stored.
       '';
     };
-
   };
 
-  ###### implementation
-
   config = lib.mkIf config.services.tftpd.enable {
-
     services.xinetd.enable = true;
 
     services.xinetd.services = lib.singleton {
@@ -42,7 +34,5 @@
       server = "${pkgs.netkittftp}/sbin/in.tftpd";
       serverArgs = "${config.services.tftpd.path}";
     };
-
   };
-
 }
