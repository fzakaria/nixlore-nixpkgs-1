From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Mon, 25 Mar 2024 12:03:42 +0000
Message-ID: <280501.rc1537480564@nixpkgs.nixlore.dev>
In-Reply-To: <280501.rc1529376769@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.rc1529376769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1537480564
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -10,114 +10,159 @@
> [...]
> -    # ${coreutils}/bin/rm -rf "$tmpdir"
> +              if [[ -z "$last_tag" ]]; then
> +                  # To be extra sure, check if full history helps with finding a tag
> +                  git fetch --tags
> +                  last_tag="$(git describe --tags --abbrev=0 --match "''${tag_format}" 2> /dev/null || true)"
> +              fi
> +          else
> +              last_tag="$(git describe --tags --abbrev=0 --match "''${tag_format}" 2> /dev/null || true)"

Moved into one bash function, that gets called where needed.
