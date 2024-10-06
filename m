From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/searx: restart uwsgi when searx changes
Date: Sun, 06 Oct 2024 02:01:22 +0000
Message-ID: <346777.patch.8e34970572b9@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/8e34970572b9a790ecd451587d3524d04cc3f317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 19429ae1c904..6480062971bc 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -365,6 +365,10 @@ in
       uwsgi = mkIf cfg.configureUwsgi {
         requires = [ "searx-init.service" ];
         after = [ "searx-init.service" ];
+        restartTriggers = [
+          cfg.package
+          cfg.settingsFile
+        ] ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
       };
     };
 
