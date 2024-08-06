From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 06 Aug 2024 10:30:02 +0000
Message-ID: <325541.rc1705301222@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1704065567@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1704065567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1705301222
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  ];
> +
> +  # relax dependency constraint for mistletoe
> +  # https://github.com/WeblateOrg/weblate/commit/50df46a25dda2b7b39de86d4c65ecd7a685f62e6
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"mistletoe>=1.3.0,<1.4"' '"mistletoe>=1.3.0,<1.5"'
> +  '';

Yeah, the specific patch didn't apply. I liked the idea of having an easy way to verify that the change was also done by upstream, but ofc it doesn't guarantee anything as you said. I'll switch to `substituteInPlace` and add comments to the respective commits.
