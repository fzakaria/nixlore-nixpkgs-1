From: "transgwender" <transgwender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 21:51:14 +0000
Message-ID: <413463.rc2124989142@nixpkgs.nixlore.dev>
In-Reply-To: <413463.rc2123136693@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.rc2123136693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2124989142
X-GitHub-Login: transgwender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -867,13 +882,18 @@ in
> [...]
>                in
>                {
> -                path =
> -                  builtins.seq checkAssertion mkIf options.config.isDefined
> -                    config.config.system.build.toplevel;
> +                path = builtins.seq checkAssertion mkMerge [
> +                  (mkIf options.config.isDefined config.config.system.build.toplevel)
> +                  (mkIf (options.flake.value != null) "/nix/var/nix/profiles/per-container/${name}")

Changed to be config.flake, which indeed is the correct one and works
