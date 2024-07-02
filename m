From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Tue, 02 Jul 2024 15:56:48 +0000
Message-ID: <322600.rc1662791713@nixpkgs.nixlore.dev>
In-Reply-To: <322600.patch.9685532ff583@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev> <322600.patch.9685532ff583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#discussion_r1662791713
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -37,7 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  lib.optionals (defaultEditor != null) [
> +    ''-DGOT_DEFAULT_EDITOR="${lib.getExe defaultEditor}"''
> +  ] ++ lib.optionals withSsh [
> +    ''-DGOT_DIAL_PATH_SSH="${lib.getExe openssh}"''
> +    ''-DGOT_TAG_PATH_SSH_KEYGEN="${lib.getExe' openssh "ssh-keygen"}"''
> +  ] ++ lib.optionals stdenv.isLinux [
> +    ''-DGOT_TAG_PATH_SIGNIFY="${lib.getExe signify}"''
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.cc.isClang [
    "-Wno-error=implicit-function-declaration";
  ] ++ lib.optionals stdenv.isDarwin [
```
seems to also need this based on the CI error? Can't reproduce on Linux though oddly enough
