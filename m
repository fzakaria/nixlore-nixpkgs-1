From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 14:02:19 +0000
Message-ID: <352663.rc1825854986@nixpkgs.nixlore.dev>
In-Reply-To: <352663.rc1825788680@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.rc1825788680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825854986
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

Its case by case to be completely honest. I think just due to the sheer amount of overriding youre doing (which is a maintenance hassle) itd be generally easier for you and others if it was compatible with nixpkgs as-is. Of course, if its not possible thats a different problem.
