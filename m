From: "blyoa" <blyoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: ignore warnings when falling back to kqueue on x86_64-darwin to avoid test failures
Date: Thu, 19 Dec 2024 05:23:03 +0000
Message-ID: <348482.rc1891171917@nixpkgs.nixlore.dev>
In-Reply-To: <348482.rc1799089780@nixpkgs.nixlore.dev>
References: <348482@nixpkgs.nixlore.dev> <348482.rc1799089780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348482#discussion_r1891171917
X-GitHub-Login: blyoa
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

@SuperSandro2000
Thank you for the reply!

I updated the PR based on https://github.com/blyoa/nixpkgs/commit/4ecf03f8d81164c18684d423cf2c218cc5594386 and rebased the head branch to resolve the conflict.
