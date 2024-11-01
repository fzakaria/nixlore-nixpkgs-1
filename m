From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 13:39:57 +0000
Message-ID: <352663.rc1825830370@nixpkgs.nixlore.dev>
In-Reply-To: <352663.rc1825788680@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.rc1825788680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825830370
X-GitHub-Login: jorikvanveen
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

Most requirements could probably be patched to the current nixpkgs version. Is this preferred over making sure the standard pyproject.toml is satisfied?
