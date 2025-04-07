From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd-dispatcher: use writeShellScript to ease use
Date: Mon, 07 Apr 2025 11:40:27 +0000
Message-ID: <370347.rc2031057680@nixpkgs.nixlore.dev>
In-Reply-To: <370347.patch.7a564cf0cd0e@nixpkgs.nixlore.dev>
References: <370347@nixpkgs.nixlore.dev> <370347.patch.7a564cf0cd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370347#discussion_r2031057680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -102,21 +102,23 @@ in
> [...]
> +                    pkgs.writeShellApplication {
> +                      inherit name;
> +                      text = cfg.script;
> +                    }
> +                  }/bin/${name} $out/${state}.d/${name}'') cfg.onState
> +              ))
> +            ) cfg.rules
> +          )}'';

```suggestion
        '' + lib.concatStrings (
          lib.mapAttrsToList (
            name: cfg:
            (lib.concatStrings (
              map (state: ''
                mkdir -p $out/${state}.d
                ln -s ${lib.getExe
                  (pkgs.writeShellApplication {
                    inherit name;
                    text = cfg.script;
                  }
                }) $out/${state}.d/${name}
              '') cfg.onState
            ))
          ) cfg.rules
         );
```

I think we can do two small improvements here. One to append the multiline strings to reduce the intendation a bit and two that we use lib.getExe which writeShellApplication sets to name.
