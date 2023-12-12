From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] irrd: 4.3.0.post1 -> 4.4.2
Date: Tue, 12 Dec 2023 13:37:31 +0000
Message-ID: <271179.rc1424005101@nixpkgs.nixlore.dev>
In-Reply-To: <271179.patch.456fb81283c0@nixpkgs.nixlore.dev>
References: <271179@nixpkgs.nixlore.dev> <271179.patch.456fb81283c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271179#discussion_r1424005101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -61,24 +42,24 @@ in
> [...]
>    ];
> +
>    postPatch = ''
> -    substituteInPlace setup.py --replace psycopg2-binary psycopg2
> +    substituteInPlace pyproject.toml \
> +    --replace poetry.masonry.api poetry.core.masonry.api \
> +    --replace "[\"poetry\"]" "[\"poetry-core\"]"
>    '';

Submit this upstream.
