From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Fri, 15 Dec 2023 01:16:48 +0000
Message-ID: <272395.rc1427454280@nixpkgs.nixlore.dev>
In-Reply-To: <272395.rc1427421821@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.rc1427421821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427454280
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -10,8 +10,13 @@ This API may be changed over time if the CI workflow making use of it is adjuste
> [...]
>  - Command line: `nixpkgs-check-by-name [--base <BASE_NIXPKGS>] <NIXPKGS>`
>  - Arguments:
> -  - `<BASE_NIXPKGS>`: The path to the Nixpkgs to check against
> -  - `<NIXPKGS>`: The path to the Nixpkgs to check
> +  - `<NIXPKGS>`: The path to the Nixpkgs to check.
> +  - `<BASE_NIXPKGS>`: The path to the Nixpkgs to use as the base to compare `<NIXPKGS>` against.
> +    This allows the strictness of checks to increase over time by only preventing _new_ violations from being introduced,
> +    while allowing violations that already existed.

"Ratchet" is a great term for this idea, I updated the PR to use it! https://github.com/NixOS/nixpkgs/pull/272395/commits/79618ff8cbfb69b6eb70dbc591b42cee2fed974e
