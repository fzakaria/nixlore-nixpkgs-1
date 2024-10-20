From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: re-enable ssl_session_tickets
Date: Sun, 20 Oct 2024 12:48:36 +0000
Message-ID: <350018.patch.b560d77a7b5f@nixpkgs.nixlore.dev>
In-Reply-To: <350018@nixpkgs.nixlore.dev>
References: <350018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350018/commits/b560d77a7b5f6476a8b13c1dde3beb896ab147c9
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mozilla's [recommendations][1] no longer include this item. Per
[mozilla/server-side-tls#135][2] and
[mozilla/ssl-config-generator#252][3], it sounds like versions of nginx
prior to 1.23.2 (released 2022-10-19) didn't make it easy to properly
rotate the ticket encryption keys, but since that version it's now done
automatically. Since nixos-24.05 is already on nginx-1.26.2, it seems
safe to remove this option.

[1]: https://ssl-config.mozilla.org/#server=nginx&config=intermediate
[2]: https://github.com/mozilla/server-side-tls/issues/135
[3]: https://github.com/mozilla/ssl-config-generator/pull/252
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index cd4f404a58ee..9d1c4c1081af 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -209,8 +209,6 @@ let
 
               ssl_session_timeout 1d;
               ssl_session_cache shared:SSL:10m;
-              # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
-              ssl_session_tickets off;
               # We don't enable insecure ciphers by default, so this allows
               # clients to pick the most performant, per https://github.com/mozilla/server-side-tls/issues/260
               ssl_prefer_server_ciphers off;
