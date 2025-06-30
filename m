From: "carbolymer" <carbolymer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Mon, 30 Jun 2025 09:46:13 +0000
Message-ID: <412906.rc2174670971@nixpkgs.nixlore.dev>
In-Reply-To: <412906.rc2174576939@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev> <412906.rc2174576939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906#discussion_r2174670971
X-GitHub-Login: carbolymer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -2,44 +2,70 @@
> [...]
> +  # TODO build duplicati from source https://github.com/duplicati/duplicati/blob/master/.github/workflows/build-packages.yml
>    pname = "duplicati";
> -  version = "2.1.0.2";
> -  channel = "beta";
> -  build_date = "2024-11-29";
> +  version = "2.1.0.5";
> +  channel = "stable";
> +  buildDate = "2025-03-04";

Maybe that would be better?
```patch
diff --git i/pkgs/by-name/du/duplicati/package.nix w/pkgs/by-name/du/duplicati/package.nix
index 803bada022dd..7e7036b3817e 100644
--- i/pkgs/by-name/du/duplicati/package.nix
+++ w/pkgs/by-name/du/duplicati/package.nix
@@ -12,34 +12,45 @@
 }:

 let
-  _supportedPlatforms = {
+  supportedPlatforms = {
     "armv7l-linux" = "linux-arm7";
     "x86_64-linux" = "linux-x64";
     "aarch64-linux" = "linux-arm64";
   };
-  _platform = _supportedPlatforms."${stdenv.hostPlatform.system}";
+  platform = supportedPlatforms."${stdenv.hostPlatform.system}";
   # nix hash convert --to sri "sha256:`nix-prefetch-url --unpack https://updates.duplicati.com/stable/duplicati-2.1.0.5_stable_2025-03-04-linux-arm64-cli.zip`"
-  _fileHashForSystem = {
+  fileHashForSystem = {
     "armv7l-linux" = "sha256-FQQ07M0rwvxNkHPW6iK5WBTKgFrZ4LOP4vgINfmtq4k=";
     "x86_64-linux" = "sha256-1QspF/A3hOtqd8bVbSqClJIHUN9gBrd18J5qvZJLkQE=";
     "aarch64-linux" = "sha256-mSNInaCkNf1MBZK2M42SjJnYRtB5SyGMvSGSn5oH1Cs=";
   };
+  version = "2.1.0.5";
+  channel = "stable";
+  buildDate = "2025-03-04";
 in
 stdenv.mkDerivation (finalAttrs: {
   # TODO build duplicati from source https://github.com/duplicati/duplicati/blob/master/.github/workflows/build-packages.yml
   pname = "duplicati";
-  version = "2.1.0.5";
-  channel = "stable";
-  buildDate = "2025-03-04";
+  inherit
+    version
+    channel
+    buildDate
+    platform
+    ;

   src = fetchzip {
-    url =
-      with finalAttrs;
-      "https://updates.duplicati.com/stable/duplicati-${version}_${channel}_${buildDate}-${_platform}-cli.zip";
-    hash = _fileHashForSystem."${stdenv.hostPlatform.system}";
+    url = "https://updates.duplicati.com/stable/duplicati-${finalAttrs.version}_${finalAttrs.channel}_${finalAttrs.buildDate}-${finalAttrs.platform}-cli.zip";
+    hash = finalAttrs.passthru.fileHashForSystem."${stdenv.hostPlatform.system}";
     stripRoot = true;
   };

+  passthru = {
+    inherit
+      fileHashForSystem
+      supportedPlatforms
+      ;
+  };
+
   nativeBuildInputs = [
     autoPatchelfHook
     makeBinaryWrapper
@@ -77,6 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
       bot-wxt1221
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    platforms = builtins.attrNames _supportedPlatforms;
+    platforms = builtins.attrNames finalAttrs.passthru.supportedPlatforms;
   };
 })
```
