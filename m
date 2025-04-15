From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Tue, 15 Apr 2025 19:48:26 +0000
Message-ID: <398722.rc2045353519@nixpkgs.nixlore.dev>
In-Reply-To: <398722.patch.26886efec9bb@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev> <398722.patch.26886efec9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#discussion_r2045353519
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sooperlooper/package.nix b/pkgs/by-name/so/sooperlooper/package.nix
> @@ -67,9 +67,12 @@ stdenv.mkDerivation rec {
>      fftw
>    ];
>  
> +  # see https://bugs.gentoo.org/925275
> +  env.NIX_CFLAGS_COMPILE = "-fpermissive";

`NIX_CFLAGS_COMPILE` is not recommended to use (#79303). It breaks build system assumptions, and can break some tools. 

Looks like this is an autoconf thing so should just need this. 
> Autoconf: By setting environment variables like CFLAGS before the ./configure invocation (e.g. by writing CFLAGS = "..."; into mkDerivation)
```suggestion
  CFLAGS = "-fpermissive";
```
