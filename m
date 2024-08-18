From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: clean, format and fix build
Date: Sun, 18 Aug 2024 08:25:22 +0000
Message-ID: <335539.rc1720922939@nixpkgs.nixlore.dev>
In-Reply-To: <335539.patch.cb0b3482892d@nixpkgs.nixlore.dev>
References: <335539@nixpkgs.nixlore.dev> <335539.patch.cb0b3482892d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335539#discussion_r1720922939
X-GitHub-Login: drupol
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

Is this really needed? See this comment: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720743293
