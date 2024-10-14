From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: ignore warnings when falling back to kqueue on x86_64-darwin to avoid test failures
Date: Mon, 14 Oct 2024 09:40:30 +0000
Message-ID: <348482.rc1799089780@nixpkgs.nixlore.dev>
In-Reply-To: <348482@nixpkgs.nixlore.dev>
References: <348482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348482#discussion_r1799089780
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

Just drop https://github.com/aws/aws-sam-cli/blob/develop/pytest.ini#L7-L18 instead, we don't care about another extra warning
