From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix build
Date: Sat, 07 Jun 2025 10:11:20 +0000
Message-ID: <413721.rc2133709594@nixpkgs.nixlore.dev>
In-Reply-To: <413721.rc2133186386@nixpkgs.nixlore.dev>
References: <413721@nixpkgs.nixlore.dev> <413721.rc2133186386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413721#discussion_r2133709594
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -73,8 +71,8 @@ buildNpmPackage rec {
>        --replace-fail "useTelemetry({ version });" ""
>  
>      # fix version reported in sidebar and about page
> -    jq '.version |= "${version}"' packages/bruno-electron/package.json | sponge packages/bruno-electron/package.json
> -    jq '.version |= "${version}"' packages/bruno-app/package.json | sponge packages/bruno-app/package.json
> +    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json | ${moreutils}/bin/sponge packages/bruno-electron/package.json

Can you clarify it please?

I tried these and got the original error with `nom build .#bruno.npmDeps --rebuild`:

```diff
@@ -38,6 +39,8 @@ buildNpmPackage rec {
   nativeBuildInputs =
     [
       pkg-config
+      buildPackages.jq
+      buildPackages.moreutils
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       makeWrapper
@@ -71,8 +74,8 @@ buildNpmPackage rec {
       --replace-fail "useTelemetry({ version });" ""
 
     # fix version reported in sidebar and about page
-    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json | ${moreutils}/bin/sponge packages/bruno-electron/package.json
-    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-app/package.json | ${moreutils}/bin/sponge packages/bruno-app/package.json
+    jq '.version |= "${version}"' packages/bruno-electron/package.json | sponge packages/bruno-electron/package.json
+    jq '.version |= "${version}"' packages/bruno-app/package.json | sponge packages/bruno-app/package.json
   '';
 
   postConfigure = ''
```

```diff
@@ -44,6 +45,13 @@ buildNpmPackage rec {
       copyDesktopItems
     ];
 
+  depsBuildBuild = [
+    buildPackages.jq
+    buildPackages.moreutils
+    jq
+    moreutils
+  ];
+
   buildInputs = [
     pixman
     cairo
@@ -71,8 +79,8 @@ buildNpmPackage rec {
       --replace-fail "useTelemetry({ version });" ""
 
     # fix version reported in sidebar and about page
-    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json | ${moreutils}/bin/sponge packages/bruno-electron/package.json
-    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-app/package.json | ${moreutils}/bin/sponge packages/bruno-app/package.json
+    jq '.version |= "${version}"' packages/bruno-electron/package.json | sponge packages/bruno-electron/package.json
+    jq '.version |= "${version}"' packages/bruno-app/package.json | sponge packages/bruno-app/package.json
   '';
```

I think `buildPackages` is only needed when we need to fix some cross compilation error and the package is some compiler, which is not the case here
