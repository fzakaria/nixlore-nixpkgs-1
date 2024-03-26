From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 23:31:36 +0000
Message-ID: <299294.rc1540233728@nixpkgs.nixlore.dev>
In-Reply-To: <299294@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540233728
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Itsycal is a tiny menu bar calendar";
> +    homepage = "https://www.mowglii.com/itsycal/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ DontEatOreo ];

```console
$ nix run nixpkgs#nixpkgs-review -- pr --print-result 299294
...
error: undefined variable 'DontEatOreo'

       at /Users/ysun/.cache/nixpkgs-review/pr-299294/nixpkgs/pkgs/os-specific/darwin/itsycal/default.nix:29:43:

           28|     license = lib.licenses.mit;
           29|     maintainers = with lib.maintainers; [ DontEatOreo ];
```

Please add an entry to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix and backport it to your earliest contribution in nixpkgs where `lib.maintainers.DontEatOreo` is referenced.

I think it'd better if we involve a nixpkgs committer to see how we can resolve this, since #299032 was merged without `lib.maintainers.DontEatOreo` being defined.

Relevant: https://github.com/NixOS/nixpkgs/tree/master/maintainers

@drupol
