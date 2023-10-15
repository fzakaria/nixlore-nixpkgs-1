From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish error with ``su -`` but not with ``su``
Date: Sun, 15 Oct 2023 15:34:59 +0000
Message-ID: <261236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261236
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I become root with ``su -``, I get the following error from fish shell:
```fish
set: : invalid variable name. See `help identifiers`

/nix/store/czssfn5bm6930w407gyvhbx8qdqm4rxw-fishplugin-foreign-env-unstable-2020-02-09/share/fish/vendor_functions.d/fenv.apply.fish (line 39):
          set -g -x $key $value
          ^
in function 'fenv.apply' with arguments 'XDG_CONFIG_DIRS=/etc/xdg:/root/.nix-profile/etc/xdg:/root/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/root/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg VDPAU_DRIVER=va_gl XCURSOR_PATH=/root/.icons:/root/.local/share/icons:/root/.nix-profile/share/icons:/root/.nix-profile/share/pixmaps:/root/.local/state/nix/profile/share/icons:/root/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/root/share/icons:/etc/profiles/per-user/root/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps NO_AT_BRIDGE=1 EDITOR=emacseditor NIX_PROFILES=/run/current-system/sw\ /nix/var/nix/profiles/default\ /etc/profiles/per-user/root\ /root/.local/state/nix/profile\ /root/.nix-profile DSSI_PATH=/root/.dssi:/root/.nix-profile/lib/dssi:/run/current-system/sw/lib/dssi LXVST_PATH=/root/.lxvst:/root/.nix-profile/lib/lxvst:/run/current-system/sw/lib/lxvst NIX_PATH=/root/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix SSH_ASKPASS= VST_PATH=/root/.vst:/root/.nix-profile/lib/vst:/run/current-system/sw/lib/vst FZF_CTRL_R_OPTS=--preview\ echo\ \{\}\ \|\ sed\ \'s/\ \*\[0-9\]\*\ \*//\'\ \|\ highlight\ --syntax=zsh\ --out-format=ansi\ --preview-window\ down:10:wrap GTK_A11Y=none NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/root INFOPATH=/root/.nix-profile/info:/root/.nix-profile/share/info:/root/.local/state/nix/profile/info:/root/.local/state/nix/profile/share/info:/etc/profiles/per-user/root/info:/etc/profiles/per-user/root/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info GTK_PATH=/root/.nix-profile/lib/gtk-2.0:/root/.nix-profile/lib/gtk-3.0:/root/.nix-profile/lib/gtk-4.0:/root/.local/state/nix/profile/lib/gtk-2.0:/root/.local/state/nix/profile/lib/gtk-3.0:/root/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/root/lib/gtk-2.0:/etc/profiles/per-user/root/lib/gtk-3.0:/etc/profiles/per-user/root/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0 LESSOPEN=\|/nix/store/71qviqb9ffjq00kiq5gclzf5zqgra3s4-lesspipe-2.08/bin/lesspipe.sh\ \%s QTWEBKIT_PLUGIN_PATH=/root/.nix-profile/lib/mozilla/plugins/:/root/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/root/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/ __NIXOS_SET_ENVIRONMENT_DONE=1 LESSKEYIN_SYSTEM=/nix/store/0hxrf704qq87r0x8kd76yshj7l4jk32z-lessconfig TERMINFO_DIRS=/run/current-system/sw/share/terminfo:/root/.nix-profile/share/terminfo:/root/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/root/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo GTK3_MODULES=/nix/store/l0zghlya1j290ccmhv01wdijswc6nl20-plotinus-0.2.0/lib/libplotinus.so XDG_DATA_DIRS=/nix/store/nq9wm4fl5395h78b6bk718nm1inrjsvy-desktops/share:/nix/store/l0zghlya1j290ccmhv01wdijswc6nl20-plotinus-0.2.0/share/gsettings-schemas/plotinus-0.2.0:/root/.nix-profile/share:/root/.local/state/nix/profile/share:/etc/profiles/per-user/root/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share LIBEXEC_PATH=/root/.nix-profile/lib/libexec:/root/.local/state/nix/profile/lib/libexec:/etc/profiles/per-user/root/lib/libexec:/nix/var/nix/profiles/default/lib/libexec:/run/current-system/sw/lib/libexec PATH=/run/wrappers/bin:/root/.nix-profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin FZF_DEFAULT_OPTS=--exact\ --reverse\ --cycle\ --multi\ --select-1\ --exit-0\ --no-height\ --ansi\ --bind=alt-z:toggle-preview\ --bind=alt-w:toggle-preview-wrap\ --bind=alt-s:toggle-sort\ --bind=alt-a:toggle-all\ --bind=ctrl-a:select-all\ --bind\ \'alt-y:execute:realpath\ \{\}\ \|\ xclip\'\ --preview=\'\~/.local/bin/preview.sh\ \{\}\'\ --header\ \'alt-z:toggle-preview\ alt-w:toggle-preview-wrap\ alt-s:toggle-sort\ alt-a:toggle-all\ ctrl-a:select-all\ alt-y:yank\ path\' "" LV2_PATH=/root/.lv2:/root/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2 LADSPA_PATH=/root/.ladspa:/root/.nix-profile/lib/ladspa:/run/current-system/sw/lib/ladspa'
        called on line 48 of file /nix/store/czssfn5bm6930w407gyvhbx8qdqm4rxw-fishplugin-foreign-env-unstable-2020-02-09/share/fish/vendor_functions.d/fenv.main.fish
in function 'fenv.main' with arguments 'source /nix/store/l2zfcbkgw3yi4ck8myjh22wm34bdcdf6-set-environment'
        called on line 30 of file /nix/store/czssfn5bm6930w407gyvhbx8qdqm4rxw-fishplugin-foreign-env-unstable-2020-02-09/share/fish/vendor_functions.d/fenv.fish
in function 'fenv' with arguments 'source /nix/store/l2zfcbkgw3yi4ck8myjh22wm34bdcdf6-set-environment'
        called on line 7 of file /etc/fish/nixos-env-preinit.fish
from sourcing file /etc/fish/nixos-env-preinit.fish
        called on line 16 of file /nix/store/mnmy8xws1zxblajvnal6v11i32ji4qp6-fish-3.6.1/share/fish/__fish_build_paths.fish
from sourcing file /nix/store/mnmy8xws1zxblajvnal6v11i32ji4qp6-fish-3.6.1/share/fish/__fish_build_paths.fish
        called on line 40 of file /nix/store/mnmy8xws1zxblajvnal6v11i32ji4qp6-fish-3.6.1/share/fish/config.fish
from sourcing file /nix/store/mnmy8xws1zxblajvnal6v11i32ji4qp6-fish-3.6.1/share/fish/config.fish
        called during startup

(Type 'help set' for related documentation)
```

This does not happen with ``su`` without the ``-``.

### Steps To Reproduce
Steps to reproduce the behavior:
1. in your config, set ``users.defaultUserShell = pkgs.fish;``
2. become root with ``su -``
3. see above error

### Expected behavior
No error.

 ### Notify maintainers

@cole-h @winter @srapenne
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11pre534224.f99e5f03cc0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261236
