From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frigate: 0.14.1 -> 0.15.0
Date: Mon, 03 Mar 2025 23:37:29 +0000
Message-ID: <386266.rc1978388411@nixpkgs.nixlore.dev>
In-Reply-To: <386266.patch.5c3df8025f01@nixpkgs.nixlore.dev>
References: <386266@nixpkgs.nixlore.dev> <386266.patch.5c3df8025f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386266#discussion_r1978388411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -578,11 +583,17 @@ in
> [...]
>          intel-gpu-tools
> +        rocmPackages.rocminfo
>        ];
>        serviceConfig = {
> -        ExecStartPre = pkgs.writeShellScript "frigate-clear-cache" ''
> -          rm --recursive --force /var/cache/frigate/*
> -        '';
> +        ExecStartPre = [

Why not use [systemd.services.<name>.preStart](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=preStart) ?
