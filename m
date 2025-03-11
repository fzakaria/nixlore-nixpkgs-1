From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Tue, 11 Mar 2025 22:05:46 +0000
Message-ID: <389089.rc1990187252@nixpkgs.nixlore.dev>
In-Reply-To: <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1990187252
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    for dir in \
> +      Announcers Assets BGAnimations \
> +      BackgroundEffects BackgroundTransitions \
> +      Data GameTools NoteSkins Scripts \
> +      Themes
> +    do
> +      cp -r "/build/source/$dir" "$out/share/etterna/$dir"
> +    done

```suggestion
    cp -r /build/source/{Announcers,Assets,BGAnimations,BackgroundEffects,BackgroundTransitions,Data,GameTools,NoteSkins,Scripts,Themes} $out/share/etterna
```
Could check the contents of `/build/source/` to see if this can be simplified
