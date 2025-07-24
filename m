From: "nebulorum" <nebulorum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Thu, 24 Jul 2025 22:33:47 +0000
Message-ID: <370710.c3115205768@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3115205768
X-GitHub-Login: nebulorum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for not posting this earlier, I've got ARM running and ripping and transcoding here: https://github.com/xieve/dotfiles/blob/39fb3d5b2c1fd6e8a04bcebe0d31979045cc82ef/nixos/modules/automatic-ripping-machine.nix
> 
> If you use flakes, you can add `xieve.url = "github:xieve/dotfiles?dir=nixos";` to your inputs and then import `xieve.nixosModules.automatic-ripping-machine`.
> 
> This is currently using a heavily modified fork of ARM, because ARM previously had many hardcoded paths. I've been meaning to integrate the nix package and module into my fork and create a PR, but not gotten around to it yet.

I attempted to you this approach, and copied your module from the dot files. However when I try to build I run into:
```
         at /nix/store/xkk3kn0qlpfvbwrizg9da7djqcwphlhk-source/nixos/modules/automatic-ripping-machine.nix:23:9:
           22|   ini = pkgs.formats.iniWithGlobalSection { };
           23|   arm = self.packages.${pkgs.stdenv.hostPlatform.system}.automatic-ripping-machine;
             |         ^
           24|   cfg = config.services.automatic-ripping-machine;

       … while calling anonymous lambda
         at /nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source/lib/modules.nix:652:15:
          651|       extraArgs = mapAttrs (
          652|         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
             |               ^
          653|       ) (functionArgs f);

       … while evaluating the module argument `self' in "/nix/store/nb3g9wl3cs8qp0adnxxb7js9xwrphm8h-source/hosts/nixos/shire:anon-3:anon-1:anon-1:anon-1":

       error: attribute 'self' missing
       at /nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source/lib/modules.nix:652:66:
          651|       extraArgs = mapAttrs (
          652|         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
             |                                                                  ^
          653|       ) (functionArgs f);
```

If I load the Flake using the REPL I see the configuration found in `nixos/thegreatbelow/automatic-ripping-machine.nix`.
This still happens if I reduce the config to:

```nix
imports = lib.flatten [
    ./hardware-configuration.nix
    ./configuration.nix
    inputs.xieve.nixosModules.automatic-ripping-machine
];

services.automatic-ripping-machine = {
    enable = true;
  };
```

Any hint how to make this work? I'm on Nixos 25.05.
