From: "wjjunyor" <wjjunyor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix for headers conflict with Nginx #384842
Date: Wed, 25 Jun 2025 03:36:44 +0000
Message-ID: <419765.patch.baf12ad37827@nixpkgs.nixlore.dev>
In-Reply-To: <419765@nixpkgs.nixlore.dev>
References: <419765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419765/commits/baf12ad378270112541974b3b2c55d2e95603d12
X-GitHub-Login: wjjunyor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/onlyoffice.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 48e51b13bb39..0774bd104f37 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -145,7 +145,7 @@ in
               '';
             "~* ^(\\/cache\\/files.*)(\\/.*)".extraConfig = ''
               alias /var/lib/onlyoffice/documentserver/App_Data$1;
-              add_header Content-Disposition "attachment; filename*=UTF-8''$arg_filename";
+              more_set_headers Content-Disposition "attachment; filename*=UTF-8''$arg_filename";
 
               set $secure_link_secret verysecretstring;
               secure_link $arg_md5,$arg_expires;
