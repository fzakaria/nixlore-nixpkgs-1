From: "Ivan-I-B" <Ivan-I-B@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Commands Segfault when Updating Nixpkgs Input in a Flake.
Date: Mon, 22 Apr 2024 23:36:18 +0000
Message-ID: <305640.c2071123652@nixpkgs.nixlore.dev>
In-Reply-To: <305640@nixpkgs.nixlore.dev>
References: <305640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305640#issuecomment-2071123652
X-GitHub-Login: Ivan-I-B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue, `zsh`/`bash`, with WezTerm/Kitty/Xterm.
But it only happens with Hyprland, it does not happen on Plasma 6 (neither on Wayland or X11).
`nix-info` returns weird output:
 - system: `0`
 - host os: `Linux 6.8.6-lqx2, NixOS, 24.05 (Uakari), 24.05pre614481.5c24cf2f0a12`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `0`
 
 Problem seems to be with `nix`, as `nixos-rebuild` actually tries to do something:
 `nixos-rebuild switch`
 ```
building Nix...
/run/current-system/sw/bin/nixos-rebuild: line 171: 190245 Segmentation fault      (core dumped) "$@"
/run/current-system/sw/bin/nixos-rebuild: line 171: 190256 Segmentation fault      (core dumped) "$@"
warning: don't know how to get latest Nix
building the system configuration...
```

`nix`
```
zsh: segmentation fault (core dumped)  nix
```
