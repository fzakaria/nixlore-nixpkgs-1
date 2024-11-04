From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Mon, 04 Nov 2024 21:38:43 +0000
Message-ID: <345810.rc1828424060@nixpkgs.nixlore.dev>
In-Reply-To: <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev> <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#discussion_r1828424060
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  pythonRelaxDeps = true;
> +
> +  postInstall = ''
> +    export HOME=$(mktemp -d)
> +
> +    # Typer tries to guess the current shell by default
> +    export _TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1
> +    installShellCompletion --cmd snow \

This will not work when cross-compiling #308283
