From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 11:59:57 +0000
Message-ID: <341237.rc1756719267@nixpkgs.nixlore.dev>
In-Reply-To: <341237.patch.ccbb6c50985a@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev> <341237.patch.ccbb6c50985a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#discussion_r1756719267
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -66,6 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
>      command = "csi -version";
>    };
>  
> +  postInstall = ''
> +    for f in $out/bin/*
> +    do
> +      wrapProgram $f \
> +        --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString finalAttrs.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \

I think you're adding `CHICKEN_REPOSITORY_PATH` twice here by using `--prefix` _and_ the value?  maybe `--suffix : "$out/..."`?
