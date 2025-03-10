From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ace-of-penguins: fix build & modernize
Date: Mon, 10 Mar 2025 08:58:01 +0000
Message-ID: <384293.rc1986861040@nixpkgs.nixlore.dev>
In-Reply-To: <384293.rc1986833560@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev> <384293.rc1986833560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293#discussion_r1986861040
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -10,18 +10,21 @@
> [...]
>    };
>  
>    patches = [
>      # Fixes a bunch of miscompilations in modern environments
>      ./fixup-miscompilations.patch
> +    # make-imglib.c:205:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
> +    # imagelib.c:109:17: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
> +    ./fix-gcc-14.patch

This is very old software, so no.
But perhaps other repos have a fetcpatch-able patch to use.
