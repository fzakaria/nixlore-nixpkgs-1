From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Tue, 02 Jul 2024 20:20:28 +0000
Message-ID: <322600.rc1663123491@nixpkgs.nixlore.dev>
In-Reply-To: <322600.rc1662791713@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev> <322600.rc1662791713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#discussion_r1663123491
X-GitHub-Login: afh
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

⬜ doesn't indicate a failure to me as well as a ❌ does. I'll pay closer attention to these in the future, thanks!

And that the checks-menu is ~~hidden~~available from the green check mark is… 🤔… not so ideal. Anyway, I'm ranting 🙂
