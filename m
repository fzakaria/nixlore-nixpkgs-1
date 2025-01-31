From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Fri, 31 Jan 2025 08:38:28 +0000
Message-ID: <359496.rc1936870654@nixpkgs.nixlore.dev>
In-Reply-To: <359496.rc1936310564@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.rc1936310564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1936870654
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    fontforge
> +    python3Packages.setuptools
> +  ];
> +
> +  buildInputs = with python3Packages; [
> +    fonttools
> +    ttfautohint-py
> +  ];

Calling python packages directly works when building python modules hence it would fail for a package in `pkgs/by-name`. I have moved the rest to build inputs but it still cannot detect `fonttools`.
