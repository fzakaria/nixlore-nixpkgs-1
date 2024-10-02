From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Wed, 02 Oct 2024 00:20:56 +0000
Message-ID: <345810.rc1783667414@nixpkgs.nixlore.dev>
In-Reply-To: <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev> <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#discussion_r1783667414
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    pyyaml
> +    rich
> +    requests
> +    requirements-parser
> +    setuptools
> +    tomlkit
> +    # Typer needs to be >=0.12.5
> +    (typer.overridePythonAttrs (

I am not sure if an override like this is acceptable in a leaf package.

What I do know is that typer is load bearing for a lot of python utils so I'd expect a version bump like this to blow a lot of packages up.
