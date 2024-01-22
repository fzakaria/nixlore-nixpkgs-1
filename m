From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Mon, 22 Jan 2024 02:55:52 +0000
Message-ID: <282727.rc1461302792@nixpkgs.nixlore.dev>
In-Reply-To: <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev> <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#discussion_r1461302792
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -41,12 +41,21 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  # https://github.com/llvm/llvm-project/issues/64226
> +  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
> +    (fetchpatch {
> +      name = "0042-mbstate_t-not-defined.patch";
> +      url = "https://github.com/macports/macports-ports/raw/acd8acb171f1658596ed1cf25da48d5b932e2d19/lang/llvm-17/files/0042-mbstate_t-not-defined.patch";
> +      hash = "sha256-jo+DYA6zuSv9OH3A0bYwY5TlkWprup4OKQ7rfK1WHBI=";

```suggestion
      hash = "sha256-fVbX99W1gQrSaMFeBkzsJmNWNy0xVSw+oFvDe4AYXL0=";
      relative = "libcxx";
```
