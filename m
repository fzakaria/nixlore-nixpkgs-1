From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Sun, 03 Mar 2024 18:05:11 +0000
Message-ID: <280501.rc1510342548@nixpkgs.nixlore.dev>
In-Reply-To: <280501.rc1507504242@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.rc1507504242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1510342548
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -78,27 +88,51 @@ let
> [...]
> +                fi
> +                ${git}/bin/git fetch --depth="$depth" --tags
> +                depth=$(( $depth * 2 ))
> +            done
> +
> +            if [[ -z "$last_tag" ]]; then
> +                # To be extra sure, check if full history helps with finding a tag
> +                git fetch --tags

Refactored it to use `writeShellApplication`, added used packages to `runtimeInputs` and fixed as much as I could about the shellcheck messages.
