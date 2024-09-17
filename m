From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnInstallHook: fix temporary directory location
Date: Tue, 17 Sep 2024 19:08:50 +0000
Message-ID: <342608.patch.c499cb13990a@nixpkgs.nixlore.dev>
In-Reply-To: <342608@nixpkgs.nixlore.dev>
References: <342608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342608/commits/c499cb13990a14c9d9f8e7a381d9aac598a70b63
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the directory is being created in $src/yarnInstallHook.XXXXXX
Giving the directory a readable name is not particularly useful
---
 pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
index bef51f7ef0d7..240879ad7182 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
@@ -17,7 +17,7 @@ yarnInstallHook() {
         --offline
     )
 
-    local -r tmpDir="$(mktemp -d yarnInstallHook.XXXXXX)"
+    local -r tmpDir="$(mktemp -d)"
 
     # yarn pack does not work at all with bundleDependencies.
     # Since we are imediately unpacking, we can just remove them from package.json
