From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-shear: cleanup and set build env var
Date: Mon, 06 May 2024 15:11:57 +0000
Message-ID: <309531.rc1591158082@nixpkgs.nixlore.dev>
In-Reply-To: <309531.patch.0c08841a337d@nixpkgs.nixlore.dev>
References: <309531@nixpkgs.nixlore.dev> <309531.patch.0c08841a337d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309531#discussion_r1591158082
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-shear/package.nix b/pkgs/by-name/ca/cargo-shear/package.nix
> @@ -13,12 +21,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoSha256 = "sha256-DQjLW6NtUPERT82zIlrGRk3FffU/EfLBMgAeFfFdDxE=";
>  
> -  meta = with lib; {
> +  # https://github.com/Boshen/cargo-shear/blob/a0535415a3ea94c86642f39f343f91af5cdc3829/src/lib.rs#L20-L23
> +  SHEAR_VERSION = version;
> +  passthru.tests.version = testers.testVersion {
> +    package = cargo-shear;
> +    command = "cargo-shear --version";

```suggestion
```
this is the default https://github.com/NixOS/nixpkgs/blob/860e65d27036476edfb85dd847d982277880b143/pkgs/build-support/testers/default.nix#L60
