From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: add router_basicauth plugin
Date: Sun, 04 Aug 2024 21:11:21 +0000
Message-ID: <332335.patch.92a5b40504d5@nixpkgs.nixlore.dev>
In-Reply-To: <332335@nixpkgs.nixlore.dev>
References: <332335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332335/commits/92a5b40504d5a0388e2f7d66fa646b2946fe227f
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 1f874236fbd6..2b53fccdee25 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -46,6 +46,10 @@ let
       path = "plugins/cgi";
       inputs = [ ];
     })
+    (lib.nameValuePair "router_basicauth" {
+      path = "plugins/router_basicauth";
+      inputs = [ ];
+    })
     (lib.nameValuePair "php" {
       # usage: https://uwsgi-docs.readthedocs.io/en/latest/PHP.html#running-php-apps-with-nginx
       path = "plugins/php";
