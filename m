From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frigate: 0.14.1 -> 0.15.0
Date: Tue, 04 Mar 2025 00:15:15 +0000
Message-ID: <386266.rc1978414227@nixpkgs.nixlore.dev>
In-Reply-To: <386266.rc1978388411@nixpkgs.nixlore.dev>
References: <386266@nixpkgs.nixlore.dev> <386266.rc1978388411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386266#discussion_r1978414227
X-GitHub-Login: mweinelt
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

It was first contributed that way, and I like that I can create multiple named scripts with a clear purpose that way.
