From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Fri, 10 May 2024 11:43:07 +0000
Message-ID: <308666.c2104463558@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2104463558
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I just pushed a small branch which should fix your issue with `glib-networking`. I built the derivation locally and I get the right GIO_EXTRA_MODULES path set correctly by the `wrapGAppsHook3` script.
> 
> ```
> ❯ strings result/bin/onedriver-launcher | grep GIO
> GIO_EXTRA_MODULES
>     --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
>     --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/c8qxy21xzvz6m3lxggm5w0y2sj40ddyk-glib-networking-2.80.0/lib/gio/modules' \
> 
> ❯ strings result/bin/onedriver | grep GIO
> GIO_EXTRA_MODULES
>     --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
>     --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/c8qxy21xzvz6m3lxggm5w0y2sj40ddyk-glib-networking-2.80.0/lib/gio/modules' \
> ```

In my attempt in my previous comment, I had also tried a method that seemed to have set the correct GIO_EXTRA_MODULES path, but I tried your derivation and still:

![image](https://github.com/NixOS/nixpkgs/assets/41551785/fd1352df-cc4e-462b-a999-435fb034d9ef)

I grabbed your commit like this and it took a couple hours to build, it seems to have built a lot of programs besides onedriver, I'm still not a great nixOS wizard:

```nix
{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myHome.onedriver;

  inherit (pkgs.stdenv.hostPlatform) system;
  patchedPkgs = import (fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/4c97436473b756ee6d02e58e43de673d367c73fb.tar.gz";
        sha256 = "sha256:1xnshswwyhnx85mcrc31l8nl0naklfnq8fwfpaa6nxycl65xsw1i";
    }) {
    inherit system;
    config.allowUnfree = true;
  };

  onedriverPackage = patchedPkgs.onedriver;

in
{
  options.myHome.onedriver = with lib; {
    enable = mkEnableOption "onedriver";
    onedriverFolder = mkOption {
      type = types.str;
      example = "/mnt/hdd-btrfs/Yeshey/OneDriver";
    };
    serviceName = mkOption {
      type = types.str;
      example = "onedriver@home-yeshey-OneDriver";
      description = "use `systemd-escape --template onedriver@.service --path /path/to/mountpoint` to figure out";
    };
  };

  config = lib.mkIf cfg.enable {

    home.packages = [
      onedriverPackage
    ];
onedriver@.service --path ${cfg.onedriverFolder}";
        Unit = {
          Description = "onedriver";
        };

        Service = {
          ExecStart = "${pkgs.onedriver}/bin/onedriver ${cfg.onedriverFolder}";
          # ExecStopPost = "${wrapperDir}/bin/fusermount -uz ${cfg.onedriverFolder}";
          Restart = "on-abnormal";
          RestartSec = "3";
          RestartForceExitStatus = "2";
        };

        Install = {
          WantedBy = [ "graphical-session.target" ];
        };
      };

  };
}
```
