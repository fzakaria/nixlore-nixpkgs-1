From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Sat, 09 Nov 2024 11:30:49 +0000
Message-ID: <354137.rc1835344037@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1834629909@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1834629909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1835344037
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -444,7 +444,7 @@ rec {
>        else throw "Target specification with 1 components is ambiguous";
>      "2" = # We only do 2-part hacks for things Nix already supports
>        if elemAt l 1 == "cygwin"
> -        then { cpu = elemAt l 0;                      kernel = "windows";  abi = "cygnus";   }
> +        then mkSkeletonFromList [ (elemAt l 0) "pc" "cygwin" ]

I had a go at removing the hack altogether: https://github.com/puffnfresh/nixpkgs/commit/16e9e8bbb798604a10e8e29706b0a94146b04ba1

It feels a little bit wrong to add Cygwin as a "kernel" but it does seem to work. Let me know what you think.
