From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:03:25 +0000
Message-ID: <328849.rc1724149621@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.243856465c71@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.243856465c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724149621
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzeep/package.nix b/pkgs/by-name/li/libzeep/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "libzeep";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-74mYjz/jXzEU3j1kHSvTvZcIfX9csVJKTKONAZXUMvs=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "3.0.1 QUIET" ""

Likewise here. `sed` and a regex are likely to require less maintenance and allow for `version` and `src` to be overwritten with a newer version.
