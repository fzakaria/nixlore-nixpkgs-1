From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 07:52:57 +0000
Message-ID: <287236.rc1487355923@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486863360@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486863360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487355923
X-GitHub-Login: nazarewk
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

I'm pretty sure it would be significantly longer with `wrapProgram`, something like:
```
mkDerivation {
	pname = "xxx";
    installPhase = 
	    let
	  		exports = pipe config.environment [
	          (mapAttrsToList (name: default:
	            "--set-default '${name}' '${default}'"))
	          (concatStringsSep " ")
	        ];
		in
		"wrapProgram ${lib.getExe' cfg.package "netbird"} $out/bin/netbird${config.suffix} ${exports}";
}
```

actually makes more sense after prototyping it and seeing with own eyes
