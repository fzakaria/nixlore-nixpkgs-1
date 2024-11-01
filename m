From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 12:56:27 +0000
Message-ID: <352663.rc1825788943@nixpkgs.nixlore.dev>
In-Reply-To: <352663.patch.3acd82ec7443@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.patch.3acd82ec7443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825788943
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  };
> +
> +  # We patch the pyproject.toml to allow a slightly outdated watchfiles dependency.
> +  # The correct version is not in nixpkgs yet and overriding the version is not trivial.
> +  # (i tried)
> +  patches = [ ./allow-watchfiles-v22.patch ];
> +
> +  nativeBuildInputs = [ python3.pkgs.hatchling ];

nit: use py-pkgs here
