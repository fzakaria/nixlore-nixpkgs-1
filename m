From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Mon, 01 Jul 2024 20:22:43 +0000
Message-ID: <322600.rc1661503650@nixpkgs.nixlore.dev>
In-Reply-To: <322600.rc1661491614@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev> <322600.rc1661491614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#discussion_r1661503650
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -37,7 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
> +  env.NIX_CFLAGS_COMPILE = toString (
> +  lib.optionals (defaultEditor != null) [
> +    ''-DGOT_DEFAULT_EDITOR="${lib.getExe defaultEditor}"''
> +  ] ++ lib.optionals withSsh [
> +    ''-DGOT_DIAL_PATH_SSH="${lib.getExe openssh}"''
> +    ''-DGOT_TAG_PATH_SSH_KEYGEN="${lib.getBin openssh}/bin/ssh-keygen"''

Didn't know `getExe'` existed, thanks for bringing this to my attention, @eclairevoyant, much appreciated 🙂 

I'll update this PR accordingly.
