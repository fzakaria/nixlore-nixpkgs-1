From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtstyleplugin-kvantum: 1.0.10 -> 1.1.0
Date: Mon, 25 Mar 2024 10:09:50 +0000
Message-ID: <297048.rc1537344894@nixpkgs.nixlore.dev>
In-Reply-To: <297048.patch.b55fadd3f639@nixpkgs.nixlore.dev>
References: <297048@nixpkgs.nixlore.dev> <297048.patch.b55fadd3f639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297048#discussion_r1537344894
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
> @@ -41,10 +43,11 @@ stdenv.mkDerivation rec {
>      qtsvg
>      libX11
>      libXext
> -  ] ++ lib.optionals (!isQt6) [ qtx11extras kwindowsystem ]
> -    ++ lib.optional isQt6 qtwayland;
> +    kwindowsystem
> +  ] ++ lib.optional isQt5 qtx11extras
> +    ++ lib.optional (!isQt5) qtwayland;

Let's use `optionals` here.

It's true, it's opinionated. But `optional` vs `optionals` is always an issue for newcomers.

`optional` implicitly wrap the value in a list, while `optionals` doesn't. `optionals` have a lower cognitive load than `optional`, and I think that we should use it here.


```suggestion
  ] ++ lib.optionals isQt5 [ qtx11extras ]
    ++ lib.optionals (!isQt5) [ qtwayland ];
```
