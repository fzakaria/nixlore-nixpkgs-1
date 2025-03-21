From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Fri, 21 Mar 2025 05:58:33 +0000
Message-ID: <391594.c2742393708@nixpkgs.nixlore.dev>
In-Reply-To: <391594@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#issuecomment-2742393708
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds fine, but I found some visual glitches (on switching workspace occasionally some icon gets drawn really big possible at the mouse cursor position for a split second, and on the sculpt workspace the icon for brushes are messed up) and one crash when trying to assign a texture to the default cube to test texture painting.

Edit: stdout of my testrun:
```nushell
>>> result/bin/blender
[W][23:33:14.272851] pw.conf      | [          conf.c: 1204 pw_conf_load_conf_for_context()] setting config.name to client-rt.conf is deprecated, using client.conf
register_class(...):
Info: Registering key-config preferences class: 'Prefs', bl_idname 'Blender' has been registered before, unregistering previous
register_class(...):
Info: Registering key-config preferences class: 'Prefs', bl_idname 'Blender' has been registered before, unregistering previous
Warning: Missing Textures (or linked), detected!
Warning: Missing Textures (or linked), detected!
Warning: Missing Textures (or linked), detected!
Warning: Missing Textures (or linked), detected!
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[entry #48:1:1]
 1 │ result/bin/blender
   · ─────────┬────────
   ·          ╰── core dumped with SIGABRT (6)
   ╰────
```

F.or context my system info:
```
>>> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/vuimuich/.config/nix/nix.conf:/nix/store/48bj474dndli3kfjv7cbn041ya0pm6vy-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/vuimuich/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/vuimuich/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/vuimuich/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/riqr33jgc60nsk8w2d0blq17y8skp0yn-lix-2.91.1/share`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(vuimuich): `""`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`
 ```
