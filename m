From: "x3lfyn" <x3lfyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Sat, 01 Jun 2024 08:01:03 +0000
Message-ID: <313760.rc1623173721@nixpkgs.nixlore.dev>
In-Reply-To: <313760.rc1616209270@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev> <313760.rc1616209270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#discussion_r1623173721
X-GitHub-Login: x3lfyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15203,7 +15203,14 @@ with pkgs;
> [...]
> +  inherit
> +    ({
> +      bun = callPackage ../development/web/bun { };
> +      bunBaseline = callPackage ../development/web/bun/baseline.nix { };
> +    })
> +    bun
> +    bunBaseline
> +    ;

i've done it to bypass [this](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/check-by-name.yml) check.  without this, workflow just [failes](https://github.com/NixOS/nixpkgs/actions/runs/9196795760/job/25295724717). or this error can be ignored?
