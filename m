From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] postgresql: remove libxml http workaround
Date: Wed, 23 Oct 2024 11:30:12 +0000
Message-ID: <350694.patch.f29bd95d7171@nixpkgs.nixlore.dev>
In-Reply-To: <350694@nixpkgs.nixlore.dev>
References: <350694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350694/commits/f29bd95d71716eedf92c2f9a1dd3b53e7e36b893
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 1cf030c64951..6d13cde821f0 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -161,7 +161,7 @@ let
       zlib
       readline
       openssl
-      (libxml2.override {enableHttp = true;})
+      libxml2
       libuuid
     ]
       ++ lib.optionals icuSupport [ icu ]
