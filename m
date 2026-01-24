From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper - ERROR: Request to autoload ... before a user told the service about their session using set_config_dir
Date: Sat, 24 Jan 2026 09:57:30 +0000
Message-ID: <304006.c3794362493@nixpkgs.nixlore.dev>
In-Reply-To: <304006@nixpkgs.nixlore.dev>
References: <304006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304006#issuecomment-3794362493
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to necro that, trying to use @LunNova solution:
```
# home.nix of my hostname
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  imports = [
    ../../home-manager/home.nix
  ];

  xdg.configFile."autostart/input-mapper-autoload.desktop" =
    lib.mkIf config.services.input-remapper.enable
      {
        source = "${config.services.input-remapper.package}/share/applications/input-remapper-autoload.desktop";
      };
}
```

and I do have in default.nix:
```
services.input-remapper = {
  enable = true;
  enableUdevRules = true;
};
```

(see https://codeberg.org/geobert/nixos-cfg for whole config)

and I get this error:
```
error: attribute 'input-remapper' missing
┃        at /nix/store/sa9s2prvxdwhva96409gx1rgd07rnvb4-source/nixos/delorean/home.nix:13:14:
┃            12|   xdg.configFile."autostart/input-mapper-autoload.desktop" =
┃            13|     lib.mkIf config.services.input-remapper.enable
┃              |              ^
┃            14|       {
```

I did change `nixosConfig` for `config` as I don’t have `nixosConfig`.

What am I missing?
Thanks!
