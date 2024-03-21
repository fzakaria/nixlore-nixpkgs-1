From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Thu, 21 Mar 2024 06:26:05 +0000
Message-ID: <297627.c2011304321@nixpkgs.nixlore.dev>
In-Reply-To: <297627@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#issuecomment-2011304321
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixos/nixpkgs git:(jc/davinci-updateScript)nix-shell maintainers/scripts/update.nix --argstr package davinci-resolve
these 2 derivations will be built:
  /nix/store/rfjcnpy24xshyx41xs5y896mw4yrdglc-update-davinci-resolve.drv
  /nix/store/wwbka0kxzq8jb3ldjnhn5vz739gkphkq-packages.json.drv
building '/nix/store/rfjcnpy24xshyx41xs5y896mw4yrdglc-update-davinci-resolve.drv'...
Going to be running update for following packages:
 - davinci-resolve-18.6.5

Press Enter key to continue...

Running update for:
 - davinci-resolve-18.6.5: UPDATING ...
 - davinci-resolve-18.6.5: DONE.

Packages updated!


nixos/nixpkgs git:(jc/davinci-updateScript*)git --no-pager diff
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index d5c10ec4da02..fa1ee6d9da36 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -35,7 +35,7 @@ let
   davinci = (
     stdenv.mkDerivation rec {
       pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      version = "18.6.5";
+      version = "18.6.6";

       nativeBuildInputs = [
         (appimage-run.override { buildFHSEnv = buildFHSEnvChroot; } )
@@ -57,7 +57,7 @@ let
           outputHash =
             if studioVariant
             then "sha256-Ua5R0G4okBpz9SyyA2zn6nVflY9AlWch7Kx6PrW/nMg="
-            else "sha256-oCK7w5jB7h4PSKg2IJwriyAVi/kj4TurloBcfDAe6BQ=";
+            else "sha256-WrIQ1FHm65MOGb5HfFl2WzXYJRlqktuZdrtzcjWp1gI=";

           impureEnvVars = lib.fetchers.proxyImpureEnvVars;

nixos/nixpkgs git:(jc/davinci-updateScript*)git restore .
nixos/nixpkgs git:(jc/davinci-updateScript)nix-shell maintainers/scripts/update.nix --argstr package davinci-resolve-studio
this derivation will be built:
  /nix/store/d609yrlnwpfq6ww02ir5f5zb2ja425ss-packages.json.drv
building '/nix/store/d609yrlnwpfq6ww02ir5f5zb2ja425ss-packages.json.drv'...

Going to be running update for following packages:
 - davinci-resolve-studio-18.6.5

Press Enter key to continue...

Running update for:
 - davinci-resolve-studio-18.6.5: UPDATING ...
 - davinci-resolve-studio-18.6.5: DONE.

Packages updated!


nixos/nixpkgs git:(jc/davinci-updateScript*)git --no-pager diff
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index d5c10ec4da02..fa1ee6d9da36 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -35,7 +35,7 @@ let
   davinci = (
     stdenv.mkDerivation rec {
       pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      version = "18.6.5";
+      version = "18.6.6";

       nativeBuildInputs = [
         (appimage-run.override { buildFHSEnv = buildFHSEnvChroot; } )
@@ -57,7 +57,7 @@ let
           outputHash =
             if studioVariant
             then "sha256-Ua5R0G4okBpz9SyyA2zn6nVflY9AlWch7Kx6PrW/nMg="
-            else "sha256-oCK7w5jB7h4PSKg2IJwriyAVi/kj4TurloBcfDAe6BQ=";
+            else "sha256-WrIQ1FHm65MOGb5HfFl2WzXYJRlqktuZdrtzcjWp1gI=";

           impureEnvVars = lib.fetchers.proxyImpureEnvVars;
```


~~.. Doesnt seem to be updating the `davinci-resolve-studio` hash properly~~

Ah, since they have the same updateScript it will still run the one for davinci-resolve first and skip the one for davinci-resolve-studio
