From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Mon, 17 Feb 2025 14:23:37 +0000
Message-ID: <380807.rc1958323926@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1958323926
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,36 @@
> [...]
>    sbcl,
>  }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  kernel-version = "S39.1";
> +in
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
No C compiler is being used here
