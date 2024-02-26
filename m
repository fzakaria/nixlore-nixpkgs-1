From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Avoid re-enabling previously disabled tests
Date: Mon, 26 Feb 2024 10:51:08 +0000
Message-ID: <287794.rc1502407518@nixpkgs.nixlore.dev>
In-Reply-To: <287794.patch.72e03b91eaa7@nixpkgs.nixlore.dev>
References: <287794@nixpkgs.nixlore.dev> <287794.patch.72e03b91eaa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287794#discussion_r1502407518
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -108,6 +108,13 @@ rec {
> [...]
>    dontCheck = overrideCabal (drv: { doCheck = false; });
> +  /* The dontCheckIf variant sets doCheck = false if the condition
> +     applies. In any other case the previously set/default value is used.
> +     This prevents accidentally re-enabling tests in a later override.
> +   */
> +  dontCheckIf = condition: overrideCabal (drv:
> +    pkgs.lib.optionalAttrs condition { doCheck = false; }
> +  );

Maybe you can simplify this to this?
```suggestion
  dontCheckIf = condition: if condition then dontCheck else lib.id;
```
