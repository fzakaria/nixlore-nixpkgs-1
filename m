From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Thu, 24 Oct 2024 00:09:15 +0000
Message-ID: <350460.rc1814021366@nixpkgs.nixlore.dev>
In-Reply-To: <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev> <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#discussion_r1814021366
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
> @@ -0,0 +1,38 @@
> [...]
> +    makeFlags = common.makeFlags ++ [
> +      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
> +    ];
> +
> +    meta = common.meta // {
> +      maintainers = with lib.maintainers;
> +      common.meta.maintainers ++ [ rardiol ];
> +    };

I would recommend adding `description` and `longDescription` that says this is a fork of Cataclysm: Dark Days Ahead, mentioning the full title (Cataclysm: Bright Nights) in the `longDescription`. People might find this via package search and be confused otherwise.
