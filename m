From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 04:46:21 +0000
Message-ID: <362772.rc1877299359@nixpkgs.nixlore.dev>
In-Reply-To: <362772.patch.383458facb33@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.patch.383458facb33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877299359
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1429,6 +1429,11 @@ with pkgs;
>      withWayland = true;
>    };
>  
> +  shadps4 = callPackage ../by-name/sh/shadps4/package.nix {
> +    # relies on std::sinf & co, which was broken in GCC until GCC 14: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=79700
> +    stdenv = gcc14Stdenv;
> +  };

You *could* also pin this in the expression itself. Up to you though
