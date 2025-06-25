From: "wjjunyor" <wjjunyor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Fix for headers conflict with Nginx #384842
Date: Wed, 25 Jun 2025 03:36:43 +0000
Message-ID: <419765.patch.4d5f23cef8d6@nixpkgs.nixlore.dev>
In-Reply-To: <419765@nixpkgs.nixlore.dev>
References: <419765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419765/commits/4d5f23cef8d6a763b41709de84ab738f7607168a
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
