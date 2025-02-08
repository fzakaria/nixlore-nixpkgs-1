From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: report timezone being set in journal
Date: Sat, 08 Feb 2025 20:50:01 +0000
Message-ID: <374485.rc1947946116@nixpkgs.nixlore.dev>
In-Reply-To: <374485.rc1943664227@nixpkgs.nixlore.dev>
References: <374485@nixpkgs.nixlore.dev> <374485.rc1943664227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374485#discussion_r1947946116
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
> +        timezone="$(${lib.getExe pkgs.tzupdate} --print-only)"
> +        if [[ ! -z "$timezone" ]]; then
> +          echo setting timezone to "$timezone"

> It would be nice if the log message used real sentence capitalization and punctuation, so that it's clear where the message starts and ends. It's also useful if variable values are in some way distinguished from the surrounding text. How about something like this?

This is great, thanks!
