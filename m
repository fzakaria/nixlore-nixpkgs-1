From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-tips: init at 0-unstable-2024-11-14
Date: Thu, 14 Nov 2024 21:20:39 +0000
Message-ID: <355870.rc1842902440@nixpkgs.nixlore.dev>
In-Reply-To: <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
References: <355870@nixpkgs.nixlore.dev> <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355870#discussion_r1842902440
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    mkdir -p $out/bin $out/share
> +    cp cli-tips.sh $out/bin/cli-tips
> +    cp -r translations $out/share
> +    chmod +x $out/bin/cli-tips
> +    rm Makefile # nix tries to execute make in the buildPhase

add `dontBuild = true;` to the derivation instead
