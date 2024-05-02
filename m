From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added aarch64-darwin version of lmstudio + updated lmstudio to 0.2.22
Date: Thu, 02 May 2024 21:38:13 +0000
Message-ID: <308621.rc1588442565@nixpkgs.nixlore.dev>
In-Reply-To: <308621.rc1588414817@nixpkgs.nixlore.dev>
References: <308621@nixpkgs.nixlore.dev> <308621.rc1588414817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308621#discussion_r1588442565
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications

Thanks for your input. 
`install` seems not to copy directories (`LM Studio.app` is actually just a directory, not a file). 
Therefore, I would have to use `install` in [a very awkward way](https://unix.stackexchange.com/a/165471), I fear. Is this actually, how I should do that? 

I looked at [the spotify packaging](https://github.com/NixOS/nixpkgs/blob/ad63eec6c19c8686527f55692802c400165c7b7e/pkgs/applications/audio/spotify/darwin.nix) for reference.
