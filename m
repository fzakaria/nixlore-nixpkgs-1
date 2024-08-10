From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npmHooks.npmInstallHook: resolve symlinks when copying node_modules
Date: Sat, 10 Aug 2024 19:27:18 +0000
Message-ID: <333759.patch.d87a4b71850a@nixpkgs.nixlore.dev>
In-Reply-To: <333759@nixpkgs.nixlore.dev>
References: <333759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333759/commits/d87a4b71850a16f36f7f29bfe3741b432871ab2d
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/hooks/npm-install-hook.sh            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index 750ed421789f..b584e9d4c7e2 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -58,7 +58,7 @@ npmInstallHook() {
 
         find node_modules -maxdepth 1 -type d -empty -delete
 
-        cp -r node_modules "$nodeModulesPath"
+        cp -rL node_modules "$nodeModulesPath"
     fi
 
     runHook postInstall
