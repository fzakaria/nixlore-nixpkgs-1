From: "gcoremans" <gcoremans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generated extlinux.conf timeout does not work as expected on U-Boot
Date: Fri, 29 Nov 2024 21:10:38 +0000
Message-ID: <360230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360230
X-GitHub-Login: gcoremans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As seen on the following line, the current script to generate extlinux.conf files attempts to use a negative `TIMEOUT` value to disable prompts and instantly boot through the menu: https://github.com/NixOS/nixpkgs/blob/0c5b4ecbed5b155b705336aa96d878e55acd8685/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh#L20-L27

However, this does not work in current versions of U-Boot (I did not investigate older versions), resulting in a stuck menu if your system suffers from stray keystrokes at startup (as mine does). As proof, look at this U-Boot code which handles such menus: https://github.com/u-boot/u-boot/blob/20f641987f83c4679a1181d79a546a098f11f5ad/common/menu.c#L279

`menu_get_choice` checks for the `prompt` field, and if so, returns the default value (= instant boot). Else, it goes to the `menu_interactive_choice` function which shows a prompt with some timeout. AFAICT, it does not handle negative timeouts specially and probably just treats them as indefinite.

Instead of setting a (nonfunctional) negative `TIMEOUT` value, passing a 0 timeout to disable prompts should instead set `PROMPT 0` in extlinux.conf. This will set the `prompt` field in the `menu` struct to 0 and instantly boot through the menu. I have checked that this does indeed work in my case.

There are also currently no config options to easily influence the extlinux.conf file as it stands, except for `boot.loader.timeout`. I have currently fixed this on my machine by manually changing the file but it is unclear to me whether any new generation will cause it to be overwritten (and break my system, which is not connected to a keyboard on startup). At least a `boot.loader.extlinux.extraConfig` option or something similar would be appreciated as a stopgap.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360230
