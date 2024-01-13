From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] re-trigger CI (to be squash)
Date: Sat, 13 Jan 2024 00:45:21 +0000
Message-ID: <280623.patch.23c1a35763e1@nixpkgs.nixlore.dev>
In-Reply-To: <280623@nixpkgs.nixlore.dev>
References: <280623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280623/commits/23c1a35763e167d503a960ccaa41517734b8274c
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/hooks/npm-config-hook.sh              | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 6b2866b1a0ff..85464051d90d 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -82,6 +82,7 @@ npmConfigHook() {
     fi
 
     echo "Setting npm_config_cache to $cachePath..."
+    # do not modify .npmrc
     export npm_config_cache="$cachePath"
     export npm_config_offline="true"
     export npm_config_progress="false"
