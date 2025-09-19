From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Fri, 19 Sep 2025 22:29:15 +0000
Message-ID: <354137.rc2364678639@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1891471706@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1891471706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r2364678639
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -107,6 +107,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  makeFlags = [ ];

The way to do this is to base on `$(git merge-base master staging)`, so the commit upon which this branch is based is in `master` but the PR targets `staging`. That way, people can check out the branch if they want to not rebuild everything.

I'm going to echo Alyssa's advice: just do the right change, and let the rebuilds fall out where they may.
