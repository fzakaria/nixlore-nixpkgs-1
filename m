From: "c4lliope" <c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir / erlang OTP : enable `wxWebView`
Date: Wed, 15 Nov 2023 17:59:08 +0000
Message-ID: <267712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267712
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Elixir's Erlang VM (https://github.com/erlang/otp) is compiled with `wxWidgets` bindings called `wxErlang`.
On NixOS, the basic elixir package seems to include `wxErlang`, though `wxWebView` is missing.

`wxWebView` is necessary for more modern Elixir hybrid apps, such as:
https://github.com/elixir-desktop/desktop-example-app
This codebase is designed to run a common Phoenix-framework web app inside a desktop `wxWebView`, including local `sqlite` memory. I had some amazing success cross-compiling this to mobile also, using other wrappers inside the https://github.com/elixir-desktop org. Sadly, all of my accomplishments there seem bound to the more common Linux branches like Ubuntu / Debian / Fedora; unless a repair can be made in the nix compilation of `wxErlang`.

Also see: https://github.com/erlang/otp/blob/master/HOWTO/INSTALL.md#building-with-wxerlang

### Steps To Reproduce

```nix
{ config, pkgs, lib, ... }:

{ environment.systemPackages = with pkgs;
  let elixir = beam.packages.erlang_26.elixir_1_15;
  in [ webkitgtk wxGTK32 elixir ];

  services.xserver = { enable = true;
    desktopManager.gnome.enable = true;
    displayManager = { gdm.enable = true; gdm.wayland = false; };
  };

  environment.shells = [ pkgs.zsh ];
  programs.zsh.enable = true;
}
```

In a shell, run: `iex -e ':wx.demo'`

### Expected behavior

All of the demos inside the wxErlang widgets demo should display properly.

### Screenshots

![Screenshot from 2023-11-15 12-40-40](https://github.com/NixOS/nixpkgs/assets/30454698/64601884-8387-4bf4-9788-a47cc69c76b5)

### Additional context

```console
git clone https://github.com/elixir-desktop/desktop
cd desktop
mix deps.update --all                                                                                              │
mix deps.get
mix run                                                                                              │
# ...
# [warning] Your erlang-wx is missing wxWebView support. Will show OS browser instead
```

### Notify maintainers

especially @happysalada
also cc: @justinwood / @Br1ght0ne / @DianaOlympos / @gleber / @minijackson / @yurrriq 

### Metadata

```console
calliope@chesapeake:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11pre546442.911ad1e67f45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267712
