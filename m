From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hxtools: fix shebangs
Date: Fri, 14 Feb 2025 13:19:11 +0000
Message-ID: <382023.rc1956139133@nixpkgs.nixlore.dev>
In-Reply-To: <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
References: <382023@nixpkgs.nixlore.dev> <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382023#discussion_r1956139133
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -19,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      pkg-config
>      zstd
> +    perl
>    ];
>  
>    buildInputs = [

```suggestion
  ];

  buildInputs = [
    perl
```

`buildInputs` would be more correct, as we want `pkgsHostTarget.perl` here.
And this is even more important since `strictDeps = true`.
