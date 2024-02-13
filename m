From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 10:17:17 +0000
Message-ID: <287236.rc1487549237@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486863360@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486863360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487549237
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,418 @@
> [...]
> +                        ''test "''${${name}+X}" == X || export ${toShellVar name default}''))
> +                      (concatStringsSep "\n")
> +                    ];
> +                  in
> +                  pkgs.writeShellScriptBin "netbird${config.suffix}" ''
> +                    ${exports}
> +                    ${lib.getExe' cfg.package "netbird"} "$@"
> +                  '';

You can do something like
```nix
    stdenv.mkDerivation {
      intallPhase = ''
        wrapProgram ${lib.getExe cfg.package} $out/bin/netbird${config.suffix} ${
          concatMapStringsSep " " ({ name, value }: "--set-default '${name}' '${default}'") (
            attrsToList config.environment
          )
        }
      '';
```
The issue I had was not because of the size of the code, but reinventing the wheel ^^
