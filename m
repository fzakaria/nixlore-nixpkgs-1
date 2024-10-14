From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Mon, 14 Oct 2024 08:30:41 +0000
Message-ID: <346285.rc1798984696@nixpkgs.nixlore.dev>
In-Reply-To: <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1798984696
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Provided by environment variables in this nixpkg instead
> +    ./make_deterministic.patch
> +  ];
> +
> +  # Set the git revision and build datetime declaritively
> +  env = {
> +    GIT_HASH = src.rev;
> +    NAMIDA_COMPILE_DT = "2024-10-13 12:00:00"; # Date this package was committed

Probably better to make this a generic value like the unix epoch.
```suggestion
    NAMIDA_COMPILE_DT = "1970-01-01 00:00:00";
```
