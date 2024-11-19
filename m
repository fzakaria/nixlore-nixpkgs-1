From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] postgresqlPackages: enable update scripts and update many packages
Date: Tue, 19 Nov 2024 15:09:54 +0000
Message-ID: <356283.rc1848542423@nixpkgs.nixlore.dev>
In-Reply-To: <356283.rc1848532740@nixpkgs.nixlore.dev>
References: <356283@nixpkgs.nixlore.dev> <356283.rc1848532740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356283#discussion_r1848542423
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix
> @@ -60,70 +60,88 @@
> [...]
> -        # We'll now remove the /nix/store/<postgresql> part:
> -        if [[ -d "$out${postgresql}" ]]; then
> -            cp -alt "$out" "$out${postgresql}"/*
> -            rm -r "$out${postgresql}"
> -        fi
> +      installFlags = [
> +        "DESTDIR=${placeholder "out"}"
> +      ] ++ prevAttrs.installFlags or [ ];

Is this the same issue as https://github.com/NixOS/nixfmt/issues/228? If so, we can continue the discussion there so it's more central and not split over many PRs.
