From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 10:54:11 +0000
Message-ID: <362772.rc1877869686@nixpkgs.nixlore.dev>
In-Reply-To: <362772.rc1877299359@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.rc1877299359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877869686
X-GitHub-Login: OPNA2608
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

I think pinning here makes more sense, so it's still possible to override via `stdenv`. `shadps4.override { gcc14Stdenv = gcc15Stdenv; }` just *bothers* me. :sweat_smile:
