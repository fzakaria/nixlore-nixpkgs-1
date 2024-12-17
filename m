From: "blyoa" <blyoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: ignore warnings when falling back to kqueue on x86_64-darwin to avoid test failures
Date: Tue, 17 Dec 2024 21:56:38 +0000
Message-ID: <348482.rc1889279557@nixpkgs.nixlore.dev>
In-Reply-To: <348482.rc1799089780@nixpkgs.nixlore.dev>
References: <348482@nixpkgs.nixlore.dev> <348482.rc1799089780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348482#discussion_r1889279557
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
Thanks again for your review.

I've provided two options based on your feedback:

*   Removing the `filterwarnings` section entirely (https://github.com/blyoa/nixpkgs/commit/1e885a7bdaba1fb1e8bb03b778388c5810a3ad41)

*   Modifying the warning behavior in `pytest.ini` (https://github.com/blyoa/nixpkgs/commit/4ecf03f8d81164c18684d423cf2c218cc5594386)

Just to confirm, would you prefer the first option, removing the `filterwarnings` section entirely (1e885a7), as per your initial suggestion?

I'll be decommissioning my x86_64-darwin machine in a few days, so I won't be able to easily do local checks after that.
