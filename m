From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Wed, 16 Apr 2025 01:41:07 +0000
Message-ID: <395624.rc2045841997@nixpkgs.nixlore.dev>
In-Reply-To: <395624.patch.18130a4a5ba8@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev> <395624.patch.18130a4a5ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#discussion_r2045841997
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -1,69 +1,57 @@
> [...]
>        text = ''
>          set -o errexit
> -        latestLinux="$(curl -s https://download.todesktop.com/2003241lzgn20jd/latest-linux.yml)"
> -        version="$(echo "$latestLinux" | yq -r .version)"
> -        update-source-version beeper "$version" "" "https://download.beeper.com/versions/$version/linux/appImage/x64" --source-key=src.src
> +        latestLinux="$(curl --silent --output /dev/null --write-out "%{redirect_url}\n" https://api.beeper.com/desktop/download/linux/x64/stable/com.automattic.beeper.desktop)"
> +        version="$(echo "$latestLinux" |  grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
> +        update-source-version beeper "$version" "" "https://beeper-desktop.download.beeper.com/builds/Beeper-$version.AppImage"

Hi Andy, sorry for the delay. I’ve only set up the `updateScript` for a couple of packages, and this one had fallen outside of my experience. I spent some time this past weekend digging into it, but didn't have much success.

I tested your latest changes and noticed it still wasn’t working as expected, so I looked into `update-source-version` a bit more. Turns out, we only need to provide it with the version since the URL uses the version variable. It should look something like this:
```bash
update-source-version beeper "$version"
```
I tested this by adding a commit on top of your working branch. I manually reverted the version, ran the update script, and confirmed that it works. Here's the diff and output from the update:

Click to expand diff and output
```bash
nixos/nixpkgs git --no-pager diff zh4ngx/389967-update-beeper
diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index a3cbbed7a2be..71894952cd94 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -9,10 +9,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.0.623";
+  version = "4.0.604";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}.AppImage";
-    hash = "sha256-K043RQ5BoS1ysnmY+LpRixBmMx2XCbRzhWnWsxg26dg=";
+    hash = "sha256-60PBTfbgYf73bCY2Qxqy8I2vMCziHf5Nuw78cpbVi/8=";
   };
   appimageContents = appimageTools.extractType2 {
     inherit version pname src;
@@ -51,7 +51,7 @@ appimageTools.wrapType2 {
         set -o errexit
         latestLinux="$(curl --silent --output /dev/null --write-out "%{redirect_url}\n" https://api.beeper.com/desktop/download/linux/x64/stable/com.automattic.beeper.desktop)"
         version="$(echo "$latestLinux" |  grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
-        update-source-version beeper "$version" "" "https://beeper-desktop.download.beeper.com/builds/Beeper-$version.AppImage"
+        update-source-version beeper "$version"
       '';
     });
   };
   
   
nixos/nixpkgs nix-shell maintainers/scripts/update.nix --argstr package beeper
this derivation will be built:
  /nix/store/krdy81wbbzffrcrhvg0pr2rs3cnsih2y-packages.json.drv
building '/nix/store/krdy81wbbzffrcrhvg0pr2rs3cnsih2y-packages.json.drv'...

Going to be running update for following packages:
 - beeper-4.0.604

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - beeper-4.0.604: UPDATING ...
 - beeper-4.0.604: DONE.

Packages updated!


nixos/nixpkgs git --no-pager diff
diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 71894952cd94..d7026fb45a8c 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -9,10 +9,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.0.604";
+  version = "4.0.623";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}.AppImage";
-    hash = "sha256-60PBTfbgYf73bCY2Qxqy8I2vMCziHf5Nuw78cpbVi/8=";
+    hash = "sha256-K043RQ5BoS1ysnmY+LpRixBmMx2XCbRzhWnWsxg26dg=";
   };
   appimageContents = appimageTools.extractType2 {
     inherit version pname src;
```
Looks like it’s almost there. Sorry for the back and forth on the `updateScript` hopefully this clears things up!
