From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: clean, format and fix build
Date: Mon, 19 Aug 2024 11:00:33 +0000
Message-ID: <335539.rc1721613262@nixpkgs.nixlore.dev>
In-Reply-To: <335539.rc1720922939@nixpkgs.nixlore.dev>
References: <335539@nixpkgs.nixlore.dev> <335539.rc1720922939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335539#discussion_r1721613262
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -41,51 +47,70 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      # See https://github.com/pypa/hatch/pull/709 for the relevant code.
> +      "test_populate_default_popen_kwargs_executable"
> +    ]
> +    ++ lib.optionals stdenv.isAarch64 [ "test_resolve" ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = hatch; };
> +    updateScript = nix-update-script { };

It uses a python builder, so it gets the default updater.
