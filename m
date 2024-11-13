From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Wed, 13 Nov 2024 02:50:16 +0000
Message-ID: <354978.rc1839313353@nixpkgs.nixlore.dev>
In-Reply-To: <354978.rc1835680366@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.rc1835680366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1839313353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -1,84 +1,89 @@
> [...]
> +    depsBuildBuild = [
> +      bun
> +      nodejs-slim
>      ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> +    configurePhase = ''

Could you explain why you changed their old code, but doesn't bring any substantial improvement?

Adding makefile, just, build.sh or something else upstream is just for their convenience. Of course we should also think in a way that is convenient for us, as long as we don't break installation.

In addition, for other people's code, unless they no longer maintain it, or to improve correctness, do not make useless changes to it. This is not a respectful way to work together.
