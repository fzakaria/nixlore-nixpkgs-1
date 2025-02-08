From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch,cwtch-ui: Update to latest versions 0.1.5 and 1.15.4
Date: Sat, 08 Feb 2025 18:46:39 +0000
Message-ID: <365434.rc1947927823@nixpkgs.nixlore.dev>
In-Reply-To: <365434.rc1942196170@nixpkgs.nixlore.dev>
References: <365434@nixpkgs.nixlore.dev> <365434.rc1942196170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365434#discussion_r1947927823
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
> @@ -30,14 +30,15 @@ buildGoModule rec {
>  
>    buildPhase = ''
>      runHook preBuild
> -    make linux
> +    make libCwtch.so

I think it would be better to let folks who want to run a server enable it as an override. Since this is security-critical software, we should ship as close as possible to upstream.
