From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ace-of-penguins: fix build & modernize
Date: Sun, 23 Feb 2025 15:33:27 +0000
Message-ID: <384293.rc1966814769@nixpkgs.nixlore.dev>
In-Reply-To: <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev> <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293#discussion_r1966814769
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -10,20 +10,26 @@
> [...]
>      ./fixup-miscompilations.patch
> +    # make-imglib.c:205:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
> +    ./fix-return-mismatch.patch
>    ];
>  
> +  # Function are declared after they are used in the file, this is error since gcc-14.
> +  #   imagelib.c:109:17: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";

This is not required if you use the patch file.

Also, I'd recomment renaming the patch file to something like fix-gcc14.patch, since it's not just a return mismatch fix.
