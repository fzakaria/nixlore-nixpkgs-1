From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Mon, 06 May 2024 09:48:01 +0000
Message-ID: <274129.c2095587528@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-2095587528
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4JX 

Thanks for your help, especially since you don't actively use the extension!
It seems the extension from Unstable (rev `25865a40d14b3f9cf19f19b924e2ab4069b09588`) which is version 78 and has version-name 75 doesn't work properly and shows the following error:

```shell
┌─ gnome-shell/extensions/gtk4-ding@smedius.gitlab.com  via  
└─> ./app/ding.js

(gjs:180255): Gjs-CRITICAL **: 11:47:11.842: JS ERROR: Error: Requiring Adw, version none: Typelib file for namespace 'Adw' (any version) not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://Adw/:3:25


(gjs:180255): Gjs-CRITICAL **: 11:47:11.842: Module file:///home/andreas/Downloads/nixpkgs/result/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/ding.js threw an exception
```

Do you have any experience with this?

I've tried to modify the override to the following, but unfortunately the same issue occurs.

```nix
  (patchExtension "gtk4-ding@smedius.gitlab.com" (old: {
    nativeBuildInputs = [ wrapGAppsHook3 ];
    buildInputs = [ pkgs.libadwaita ];
    patches = [
      (substituteAll {
        inherit gjs util-linux xdg-utils;
        util_linux = util-linux;
        xdg_utils = xdg-utils;
        src = ./extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch;
        nautilus_gsettings_path = "${glib.getSchemaPath gnome.nautilus}";
      })
    ];
  }))
```
