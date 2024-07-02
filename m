From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Tue, 02 Jul 2024 20:11:11 +0000
Message-ID: <322600.rc1663106874@nixpkgs.nixlore.dev>
In-Reply-To: <322600.rc1662791713@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev> <322600.rc1662791713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#discussion_r1663106874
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

You can see this on https://github.com/NixOS/nixpkgs/commit/75e9a748a25a4723d31aaed9565abf68f73c030a, click on the green check next to the commit message, then scroll down to x86_64-darwin, the grey square is visible there. (This only works on desktop or in desktop mode in phone browsers.)
