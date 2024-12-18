From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: ignore warnings when falling back to kqueue on x86_64-darwin to avoid test failures
Date: Wed, 18 Dec 2024 21:40:11 +0000
Message-ID: <348482.rc1890869607@nixpkgs.nixlore.dev>
In-Reply-To: <348482.rc1799089780@nixpkgs.nixlore.dev>
References: <348482@nixpkgs.nixlore.dev> <348482.rc1799089780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348482#discussion_r1890869607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -105,12 +106,18 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      "-W"
> +      "ignore::DeprecationWarning"
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
> +      # Disable warnings when falling back to kqueue
> +      "-W"
> +      "ignore::UserWarning:watchdog.observers"
> +    ];

We don't want to maintain and rebase the patch file, so the sed it is https://github.com/blyoa/nixpkgs/commit/4ecf03f8d81164c18684d423cf2c218cc5594386
