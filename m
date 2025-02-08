From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: report timezone being set in journal
Date: Sat, 08 Feb 2025 20:49:02 +0000
Message-ID: <374485.rc1947945982@nixpkgs.nixlore.dev>
In-Reply-To: <374485.rc1943661413@nixpkgs.nixlore.dev>
References: <374485@nixpkgs.nixlore.dev> <374485.rc1943661413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374485#discussion_r1947945982
X-GitHub-Login: doronbehar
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

> It looks like there are no pipes in this script, so `pipefail` should be unnecessary.

Thanks you are right! I thought that pipefail is relevant for `$(tzupdate --print-only)` subshells too, but apparently I was wrong.
