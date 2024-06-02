From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Sun, 02 Jun 2024 14:40:13 +0000
Message-ID: <313760.rc1623457196@nixpkgs.nixlore.dev>
In-Reply-To: <313760.rc1616209270@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev> <313760.rc1616209270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#discussion_r1623457196
X-GitHub-Login: cdmistman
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

ah yeah, in that case, you should either:
1. move `bun/baseline.nix` to `by-name/bu/bunBaseline/package.nix` as suggested by the error message
   - you can leave `bun/default.nix` where it's at if you'd like
2. OR implement the `passthru` option as i suggested above
   - i'm realizing this would also probably mean setting `bunBaseline = pkgs.bun.passthru.baseline` in `aliases.nix` instead of modifying `all-packages.nix`

@06kellyjac seems to prefer option 1, i personally prefer option 2, i don't think either of us will care which gets implemented so the decision is up to you :)
