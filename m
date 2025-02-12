From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npmHooks.npmConfigHook: Fix `nodeSrc` directly use `nodejs`
Date: Wed, 12 Feb 2025 09:09:43 +0000
Message-ID: <381409.patch.972979724f80@nixpkgs.nixlore.dev>
In-Reply-To: <381409@nixpkgs.nixlore.dev>
References: <381409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381409/commits/972979724f803bb10451c0f77ab2927238fae1a3
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodeSrc` was set to the source of `nodejs`, from my understanding
`node-gyp` use `npm_config_nodedir` (the value of `nodeSrc`) to search
for headers file in the `include` directory.
But the source of `nodejs` does not provide the said folder causing error like:

```
WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/akcrla03vhw2hhdd6d5fwkbglincjvvy-nodejs-22.13.1-source/include/node/config.gypi'
```

Fix #372605
---
 pkgs/build-support/node/build-npm-package/hooks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index db5a13cad19b..bc2ce9cbe9e7 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -17,7 +17,7 @@
   npmConfigHook = makeSetupHook {
     name = "npm-config-hook";
     substitutions = {
-      nodeSrc = srcOnly nodejs;
+      nodeSrc = nodejs;
       nodeGyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
       npmArch = stdenv.targetPlatform.node.arch;
       npmPlatform = stdenv.targetPlatform.node.platform;
