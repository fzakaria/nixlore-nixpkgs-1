From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Fri, 19 Sep 2025 22:43:00 +0000
Message-ID: <354137.rc2364725828@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1891471706@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1891471706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r2364725828
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -107,6 +107,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  makeFlags = [ ];

I just want to be sure that I'm not introducing unexpected changes to other platforms.  If I'm careful to avoid rebuilds, I can just run a nixpkgs-review against master and see 0 package changes on e.g. linux.

As long as I have changes to something like bash in there, it gets very difficult to identify unintended changes.  Or at least I haven't found a good way to do it.

If I have to, I can always keep my minimal rebuild branch locally, and test that before squashing the cleanups and making a PR to staging.
