From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 14:14:10 +0000
Message-ID: <352663.rc1825868731@nixpkgs.nixlore.dev>
In-Reply-To: <352663.rc1825788680@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.rc1825788680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825868731
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-6KtC5VuG3x07VTenpyDAJr9KO4jdTCFk1u/pSoyYPsc=";
> +  };
> +
> +  # We patch the pyproject.toml to allow a slightly outdated watchfiles dependency.
> +  # The correct version is not in nixpkgs yet and overriding the version is not trivial.
> +  # (i tried)
> +  patches = [ ./allow-watchfiles-v22.patch ];

From matrix: https://matrix.to/#/!kjdutkOsheZdjqYmqp%3Anixos.org/%241sPNgtk0FyKTPgCoj5JHYfRZe4ZJ5Fq6d-zsNhRKoYM

Since this is an app it should be fine to use overrides here, though instead use packageOverrides (idk how this works but I can take a look at it later if you want)
