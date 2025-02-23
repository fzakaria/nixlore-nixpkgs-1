From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ace-of-penguins: fix build & modernize
Date: Sun, 23 Feb 2025 16:43:33 +0000
Message-ID: <384293.rc1966831907@nixpkgs.nixlore.dev>
In-Reply-To: <384293.rc1966828750@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev> <384293.rc1966828750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293#discussion_r1966831907
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -10,18 +10,22 @@
> [...]
>  
>    patches = [
>      # Fixes a bunch of miscompilations in modern environments
>      ./fixup-miscompilations.patch
> +    # make-imglib.c:205:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
> +    ./fix-return-mismatch.patch
> +    # imagelib.c:109:17: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
> +    ./fix-implicit-function-declaration.patch

I didn't notice ctype there, sorry. 

IMO each patch should fix the matching error. However, it is a good idea to combine them into one patch as `fix-gcc-14.patch`.
