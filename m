From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 25 Feb 2025 15:20:31 +0000
Message-ID: <384974.rc1970001484@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r1970001484
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +        ./nuget-config.patch
> +      ]
> +      ++ lib.optionals (lib.versionOlder version "6.0") [
> +        # See https://github.com/Sonarr/Sonarr/issues/7442 and
> +        # https://github.com/Sonarr/Sonarr/pull/7443.
> +        # Unfortunately, the .NET 8 upgrade was only merged into the v5 branch,
> +        # and it may take some time for that to become stable.
> +        # However, the patches cleanly apply to v4 as well.

```suggestion
        # See https://github.com/Radarr/Radarr/pull/10258
        # Unfortunately, the .NET 8 upgrade will be merged into the v6 branch,
        # and it may take some time for that to become stable.
        # However, the patches cleanly apply to v5 as well.
```
