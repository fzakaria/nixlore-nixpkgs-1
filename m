From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: setup logrotate to send kill USR1 signal only once
Date: Sat, 07 Dec 2024 08:52:43 +0000
Message-ID: <362733.patch.e32b3af849f4@nixpkgs.nixlore.dev>
In-Reply-To: <362733@nixpkgs.nixlore.dev>
References: <362733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362733/commits/e32b3af849f4e3d4e8b691368a7246f6bd636a73
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by setting `sharedscripts = true` so that nginx receive
the kill USR1 signal only once at the end, instead of once per log file.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e80013158b59..cff46c4ab23e 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1754,6 +1754,8 @@ in
       rotate = 26;
       compress = true;
       delaycompress = true;
+      # Run postrotate script only once after rotation of all log files:
+      sharedscripts = true;
       postrotate = "[ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`";
     };
   };
