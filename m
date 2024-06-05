From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seafile: add persistent user, configurable storage path, and gc service
Date: Wed, 05 Jun 2024 04:39:55 +0000
Message-ID: <290104.rc1626931049@nixpkgs.nixlore.dev>
In-Reply-To: <290104.rc1623663581@nixpkgs.nixlore.dev>
References: <290104@nixpkgs.nixlore.dev> <290104.rc1623663581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290104#discussion_r1626931049
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -293,6 +340,54 @@ in
> [...]
> +            installedMinor=$(cat "${seafRoot}/server-setup" | cut -d"-" -f1 | cut -d"." -f2)
> +            pkgMajor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f1)
> +            pkgMinor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f2)
> +
> +            if [[ $installedMajor == $pkgMajor && $installedMinor == $pkgMinor ]]; then
> +               :
> +            else
> +                echo "Server not upgraded yet" >&2

Was kept to match the main script, but that isn't too useful I guess.
