From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-tips: init at 0-unstable-2024-11-14
Date: Thu, 14 Nov 2024 21:22:14 +0000
Message-ID: <355870.rc1842903879@nixpkgs.nixlore.dev>
In-Reply-To: <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
References: <355870@nixpkgs.nixlore.dev> <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355870#discussion_r1842903879
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    mkdir -p $out/bin $out/share
> +    cp cli-tips.sh $out/bin/cli-tips
> +    cp -r translations $out/share
> +    chmod +x $out/bin/cli-tips

Instead of copying and chmod-ing, just `install` it in one step. Also, this should be in `installPhase` and not `configurePhase`
```suggestion
    mkdir -p $out/share
    install -Dm755 cli-tips.sh $out/bin/cli-tips
    cp -r translations $out/share
```
