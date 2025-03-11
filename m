From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: remove .la files
Date: Tue, 11 Mar 2025 16:06:58 +0000
Message-ID: <389009.rc1989647604@nixpkgs.nixlore.dev>
In-Reply-To: <389009.patch.2b21c29f9a55@nixpkgs.nixlore.dev>
References: <389009@nixpkgs.nixlore.dev> <389009.patch.2b21c29f9a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389009#discussion_r1989647604
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -313,6 +311,9 @@ originalAttrs:
>        # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
>        rm -rf $out/bin/gccbug
>  
> +      # Remove .la files, they're incorrectly generated and confuse libtool

Is this an upstream GCC problem, or because we're moving stuff around?  (Incorrectly generated implies the former.)
