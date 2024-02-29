From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Thu, 29 Feb 2024 12:41:34 +0000
Message-ID: <280501.rc1507515791@nixpkgs.nixlore.dev>
In-Reply-To: <280501.rc1507501350@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.rc1507501350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1507515791
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -78,27 +88,51 @@ let
> [...]
> +                ${git}/bin/git fetch --depth="$depth" --tags
> +                depth=$(( $depth * 2 ))
> +            done
> +
> +            if [[ -z "$last_tag" ]]; then
> +                # To be extra sure, check if full history helps with finding a tag
> +                git fetch --tags
> +                last_tag="$(${git}/bin/git describe --tags --abbrev=0 2> /dev/null || true)"

also, we might simplify the `tag_format` check by passing `--match` to the git command, though note that `--match` uses a _glob_ pattern
