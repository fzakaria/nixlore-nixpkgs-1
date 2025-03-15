From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Sat, 15 Mar 2025 01:05:46 +0000
Message-ID: <389089.rc1996476200@nixpkgs.nixlore.dev>
In-Reply-To: <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1996476200
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/etterna}
> +    mkdir -p $out/share/applications
> +    # copy select necessary game files into virtual fs
> +    cp -r /build/source/{Announcers,Assets,BGAnimations,BackgroundEffects,BackgroundTransitions,Data,GameTools,NoteSkins,Scripts,Themes} "$out/share/etterna/$dir"
> +
> +    # copy binary
> +    cp /build/source/Etterna $out/bin/etterna-unwrapped

I assume this makes `etterna-unwrapped` available in the user's `$PATH`, which might not be wanted
