From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 15:08:55 +0000
Message-ID: <320502.rc1661199103@nixpkgs.nixlore.dev>
In-Reply-To: <320502.rc1661085159@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.rc1661085159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1661199103
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -1,42 +1,57 @@
>  {
>    lib,
>    stdenv,
> -  fetchurl,
> -  zlib,
>    bzip2,
>    cmake,
> +  fetchurl,

The file https://github.com/ablab/spades/blob/next/src/CMakeListsInternal.txt is empty in the SPAdes-4.0.0.tar.gz release file. That makes the "github" version tests failing as they probably included some tests that are to be run only from their dev environement.
I thought that the flag `-DSPADES_BUILD_INTERNAL=OFF` would disable this, but it does nothing...
So, I emptied the CMakeListsInternal.txt as they did for their release file...
