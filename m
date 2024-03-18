From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Mon, 18 Mar 2024 14:24:52 +0000
Message-ID: <296866.c2004060472@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2004060472
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I just tested this in my flake, so far I haven't ran into the inital pinentry conflict but another issue has arisen related to gnome.nix:
```
> Building NixOS configuration
warning: updating lock file '/home/novaviper/Documents/NixConfig/flake.lock':
• Added input 'nixpkgs-xserver':
    'github:SuperSandro2000/nixpkgs/124ec2d9d65e19297a3f1fbd298288a022e2267a' (2024-03-18)
error:
       … while calling the 'seq' builtin

         at /nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source/lib/modules.nix:322:18:

          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          323|         _module = checked (config._module);

       … while evaluating a branch condition

         at /nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source/lib/modules.nix:261:9:

          260|       checkUnmatched =
          261|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          262|           let

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `services.xserver.desktopManager.gnome3.flashback' in `/nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source/nixos/modules/services/x11/desktop-managers/gnome.nix' is already declared in `/nix/store/jxbmm0y31wia2h5m40magrdyalga7ydi-source/nixos/modules/services/x11/desktop-managers/gnome.nix'.
```
Flake nixpkg info:
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240316.c75037b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source`
```

Edit:
~~Ah I just realized I'm on the `nixos-unstable` branch and not on `nixos-unstable-small` like I was before, switching and will test again~~ Still broken even on `nixos-unstable-small`, same error as stated above
