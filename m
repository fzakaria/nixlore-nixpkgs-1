From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 20:14:03 +0000
Message-ID: <387294.c2715603250@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2715603250
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could this be all that needs to change?
> > ```
> > diff --git i/pkgs/development/tools/electron/info.json w/pkgs/development/tools/electron/info.json
> > index 6847c0d38e98..4b03df4101f8 100644
> > --- i/pkgs/development/tools/electron/info.json
> > +++ w/pkgs/development/tools/electron/info.json
> > @@ -1937,7 +1937,7 @@
> >              }
> >          },
> >          "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
> > -        "modules": "133",
> > +        "modules": 133,
> >          "node": "22.14.0",
> >          "version": "35.0.1"
> >      }
> > ```
>
> This leads to this error:
>
> ```
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:34:12:
>            33|
>            34|   strict = derivationStrict drvAttrs;
>              |            ^
>            35|
>      
>       … while evaluating derivation 'nixos-system-nixos-24.11.715519.ebe2788eafd5'
>          whose name attribute is located at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7
> 
>        … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-24.11.715519.ebe2788eafd5'
>          at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2272:
>        … while evaluating the option `system.systemBuilderCommands':
> 
>       [...]
> 
>        error: expected a string but found an integer: 133
> ```
>
> I think I already tried that before ending up with my solution. But I guess a straight conversion to int with `lib.toInt` could lead to breaking Electron < 35 as suggested by @TomaSajt.

How can this possibly be an eval error?
Could you run with `--show-trace`
