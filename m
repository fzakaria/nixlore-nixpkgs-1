From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: report timezone being set in journal
Date: Wed, 05 Feb 2025 21:06:10 +0000
Message-ID: <374485.rc1943662072@nixpkgs.nixlore.dev>
In-Reply-To: <374485.patch.f74883a69121@nixpkgs.nixlore.dev>
References: <374485@nixpkgs.nixlore.dev> <374485.patch.f74883a69121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374485#discussion_r1943662072
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
> @@ -28,7 +28,12 @@ in {
>        wants = [ "network-online.target" ];
>        after = [ "network-online.target" ];
>        script = ''
> -        timedatectl set-timezone "$(${lib.getExe pkgs.tzupdate} --print-only)"
> +        set -uo pipefail
> +        timezone="$(${lib.getExe pkgs.tzupdate} --print-only)"
> +        if [[ ! -z "$timezone" ]]; then

This can be simplified to
```suggestion
        if [[ -n "$timezone" ]]; then
```
