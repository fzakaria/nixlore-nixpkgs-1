From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Wed, 08 Jan 2025 17:02:56 +0000
Message-ID: <362297.c2578178353@nixpkgs.nixlore.dev>
In-Reply-To: <362297@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#issuecomment-2578178353
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you put the yarn hooks in the inputs you could also make use of them: (installHook is not need with a custom installPhase)
```diff
diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
index 3c06c3956719..15ff82ebefbf 100644
--- a/pkgs/by-name/ya/yao-pkg/package.nix
+++ b/pkgs/by-name/ya/yao-pkg/package.nix
@@ -35,28 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     yarn
     yarnBuildHook
     yarnConfigHook
-    yarnInstallHook
   ];
 
-  configurePhase = ''
-    runHook preConfigure
-
+  preConfigure = ''
     export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror ${finalAttrs.offlineCache}
     fixup-yarn-lock yarn.lock
-    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
-    patchShebangs node_modules
-
-    runHook postConfigure
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline prepare
-
-    runHook postBuild
-  '';
+  yarnBuildScript = "prepare";
 
   installPhase = ''
     runHook preInstall
```
