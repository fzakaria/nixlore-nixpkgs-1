From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Sun, 06 Apr 2025 20:40:06 +0000
Message-ID: <395624.r2745266488@nixpkgs.nixlore.dev>
In-Reply-To: <395624@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#pullrequestreview-2745266488
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

If you are interested here are the changes to improve the update script. I can add them in a separate PR too if you would prefer.

Running the update script from master with changes:

```bash
nixos/nixpkgs nix-shell maintainers/scripts/update.nix --argstr package beeper
these 2 derivations will be built:
  /nix/store/p68v7ax4gy2vc5kl9q5w9ikdjwwnw3ly-update-beeper.drv
  /nix/store/yrjjgq8k988jc6zl4w5z19j0chsd2rwp-packages.json.drv
building '/nix/store/p68v7ax4gy2vc5kl9q5w9ikdjwwnw3ly-update-beeper.drv'...
building '/nix/store/yrjjgq8k988jc6zl4w5z19j0chsd2rwp-packages.json.drv'...

Going to be running update for following packages:
 - beeper-3.110.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - beeper-3.110.1: UPDATING ...
 - beeper-3.110.1: DONE.

Packages updated!
```

Git changes:

```bash
diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index e25728089d55..cc6655c1558a 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -11,10 +11,10 @@
 }:
 let
   pname = "beeper";
-  version = "3.110.1";
+  version = "4.0.584";
   src = fetchurl {
-    url = "https://download.beeper.com/versions/3.110.1/linux/appImage/x64";
-    hash = "sha256-AwPYwA93zOxExxhkLpCUKsQC/ylKSAygdHBUjd5ZKZk=";
+    url = "https://beeper-desktop.download.beeper.com/builds/Beeper-4.0.584.AppImage";
+    hash = "sha256-xKOVU1AiOfC7QIMn0ErUDVOVjho6cm2qXY1X2zk2kgs=";
   };
   appimage = appimageTools.wrapType2 {
     inherit version pname src;
@@ -56,14 +56,13 @@ stdenvNoCC.mkDerivation rec {
       name = "update-beeper";
       runtimeInputs = [
         curl
-        yq
         common-updater-scripts
       ];
       text = ''
         set -o errexit
-        latestLinux="$(curl -s https://download.todesktop.com/2003241lzgn20jd/latest-linux.yml)"
-        version="$(echo "$latestLinux" | yq -r .version)"
-        update-source-version beeper "$version" "" "https://download.beeper.com/versions/$version/linux/appImage/x64" --source-key=src.src
+        latestLinux="$(curl --silent --output /dev/null --write-out "%{redirect_url}\n" https://api.beeper.com/desktop/download/linux/x64/stable/com.automattic.beeper.desktop)"
+        version="$(echo "$latestLinux" |  grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
+        update-source-version beeper "$version" "" "https://beeper-desktop.download.beeper.com/builds/Beeper-$version.AppImage" --source-key=src.src
       '';
     });
   };
```

Reviewed-by: jshcmpbll <jshcmpbll@users.noreply.github.com>
