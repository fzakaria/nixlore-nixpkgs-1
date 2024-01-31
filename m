From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois@postu.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtorrent: rpcsock perm should reflect provided options
Date: Wed, 31 Jan 2024 16:06:23 +0000
Message-ID: <285299.patch.22bf6bff58af@nixpkgs.nixlore.dev>
In-Reply-To: <285299@nixpkgs.nixlore.dev>
References: <285299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285299/commits/22bf6bff58af5845960a84fc98304a0717e19e05
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/rtorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index 699f3be82a9d..fd9964e76c02 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -180,7 +180,7 @@ in {
 
       # XMLRPC
       scgi_local = (cfg.rpcsock)
-      schedule = scgi_group,0,0,"execute.nothrow=chown,\":rtorrent\",(cfg.rpcsock)"
+      schedule = scgi_group,0,0,"execute.nothrow=chown,\":${cfg.group}\",(cfg.rpcsock)"
       schedule = scgi_permission,0,0,"execute.nothrow=chmod,\"g+w,o=\",(cfg.rpcsock)"
     '';
 
