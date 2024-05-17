From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 17 May 2024 14:48:35 +0000
Message-ID: <287236.rc1605133156@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1605109742@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1605109742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1605133156
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,513 @@
> [...]
>                  defaultText = literalExpression ''
>                    {
> -                    NB_CONFIG = "/var/lib/''${stateDir}/config.json";
> -                    NB_LOG_FILE = "console";
> -                    NB_WIREGUARD_PORT = builtins.toString port;
> -                    NB_INTERFACE_NAME = name;
> -                    NB_DAMEON_ADDR = "/var/run/''${stateDir}"
> +                    NB_CONFIG = "/var/lib/''${config.name}/config.json";

Maybe introducing a `stateDir` option that defaults to `netbird-${name}` would suffice.
