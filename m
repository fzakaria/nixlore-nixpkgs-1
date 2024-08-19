From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redisinsight: fix build
Date: Mon, 19 Aug 2024 18:11:14 +0000
Message-ID: <335874.patch.ef69e580f110@nixpkgs.nixlore.dev>
In-Reply-To: <335874@nixpkgs.nixlore.dev>
References: <335874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335874/commits/ef69e580f110b419b837040ac961bbc2b13cd2de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/redisinsight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/redisinsight/default.nix b/pkgs/development/tools/redisinsight/default.nix
index 4395bc7a040e..1ea9f69241a6 100644
--- a/pkgs/development/tools/redisinsight/default.nix
+++ b/pkgs/development/tools/redisinsight/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     fixup-yarn-lock
     nodejs
     makeWrapper
-    python3
+    (python3.withPackages (ps: [ ps.setuptools ]))
     nest-cli
     libsass
     pkg-config
