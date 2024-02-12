From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 12 Feb 2024 09:07:31 +0000
Message-ID: <287236.rc1485893775@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1485893775
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,383 @@
> [...]
> +                      (map (assignment: "export ${assignment}"))
> +                      (concatStringsSep "\n")
> +                    ];
> +                    mkWrapper = tool: pkgs.writeShellScriptBin "${tool}${config.suffix}" ''
> +                      ${exports}
> +                      ${lib.getExe' cfg.package tool} "$@"
> +                    '';
> +                    tools = [ "netbird" "netbird-mgmt" "netbird-signal" ];

Only `netbird` is needed for the client, everything else is for the server
