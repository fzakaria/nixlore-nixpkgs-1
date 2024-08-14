From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nodejs: set npm_config_nodedir in setupHook
Date: Wed, 14 Aug 2024 16:41:04 +0000
Message-ID: <334662.patch.fc2174809fe2@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/fc2174809fe21f5229a4646a9d4c53f97599a4e3
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/setup-hook.sh | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/web/nodejs/setup-hook.sh b/pkgs/development/web/nodejs/setup-hook.sh
index 878e0693a1e6..86c4bbff16b6 100644
--- a/pkgs/development/web/nodejs/setup-hook.sh
+++ b/pkgs/development/web/nodejs/setup-hook.sh
@@ -3,3 +3,14 @@ addNodePath () {
 }
 
 addEnvHooks "$hostOffset" addNodePath
+
+nodejs_nodedir_postHook() {
+    # Set Node.js header path for node-gyp that needs include/node/common.gypi.
+    # https://github.com/nodejs/node-gyp/blob/e6f4ede10cca28e9edeaa85d7830914c5d1499c7/lib/configure.js#L251-L256
+    export npm_config_nodedir=@include@
+}
+
+# Only when nodejs is in buildInputs or equivalent, unless strictDeps is not set.
+if [[ -z $strictDeps || $hostOffset -gt 0 ]]; then
+    postHooks+=(nodejs_nodedir_postHook)
+fi
