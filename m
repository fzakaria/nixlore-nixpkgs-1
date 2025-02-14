From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitweb: allow using nice URLs
Date: Fri, 14 Feb 2025 08:08:54 +0000
Message-ID: <381978.patch.3c85addbca98@nixpkgs.nixlore.dev>
In-Reply-To: <381978@nixpkgs.nixlore.dev>
References: <381978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381978/commits/3c85addbca988fd6a44fbd5880c011071542a5db
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitweb recognizes two kinds of URL:

    http://example.org/gitweb/?p=owner/repo.git;a=summary
    http://example.org/gitweb/owner/repo.git

Previously, the default NixOS configuration worked only with the
former one. This commit adds support for the latter.

To make gitweb generate the links in the latter format, one should put

    $feature{'pathinfo'}{'default'} = [1];

into the configuration file, as shown in the example.

See https://github.com/git/git/blob/e2067b49ecaef9b7f51a17ce251f9207f72ef52d/gitweb/gitweb.perl#L398-L415
for details.
---
 nixos/modules/services/misc/gitweb.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/gitweb.nix b/nixos/modules/services/misc/gitweb.nix
index 65f923add2d5..96976d13618b 100644
--- a/nixos/modules/services/misc/gitweb.nix
+++ b/nixos/modules/services/misc/gitweb.nix
@@ -36,6 +36,7 @@ in
         $feature{'highlight'}{'default'} = [1];
         $feature{'ctags'}{'default'} = [1];
         $feature{'avatar'}{'default'} = ['gravatar'];
+        $feature{'pathinfo'}{'default'} = [1];
       '';
     };
 
@@ -153,6 +154,8 @@ in
             include ${config.services.nginx.package}/conf/fastcgi_params;
             fastcgi_param GITWEB_CONFIG ${cfg.gitwebConfigFile};
             fastcgi_pass unix:/run/gitweb/gitweb.sock;
+            fastcgi_split_path_info ^(${cfg.location}/)(.*)$;
+            fastcgi_param PATH_INFO $fastcgi_path_info;
           '';
         };
       };
