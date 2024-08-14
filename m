From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dirbuster: fix usage with wordlists package
Date: Wed, 14 Aug 2024 00:49:36 +0000
Message-ID: <334496.rc1716157139@nixpkgs.nixlore.dev>
In-Reply-To: <334496.patch.b412803d7c56@nixpkgs.nixlore.dev>
References: <334496@nixpkgs.nixlore.dev> <334496.patch.b412803d7c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334496#discussion_r1716157139
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
> @@ -47,9 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -r lib/ $out/share/java/lib/
>  
>      # Copy wordlists
> -    mkdir -p $out/share/dirbuster
> +    mkdir -p $out/share/{dirbuster,wordlists}
>      for f in *.txt; do
>        cp $f $out/share/dirbuster/
> +      cp $f $out/share/wordlists/

Would you make this a symlink to avoid duplication please?
