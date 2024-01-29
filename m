From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:58:05 +0000
Message-ID: <283768.rc1469557144@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469557144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
> @@ -1,34 +1,69 @@
> [...]
> -
>  buildGoModule rec {
>    pname = "netclient";
> -  version = "0.22.0";
>  
> +  version = "unstable-2024-01-26";
> +  # TODO: switch to upstream after https://github.com/gravitl/netclient/pull/682
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=fix-sso" ]; };

passthru should be placed before meta
