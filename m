From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Fri, 08 Nov 2024 22:15:02 +0000
Message-ID: <354137.rc1835109173@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1834629909@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1834629909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1835109173
X-GitHub-Login: Ericson2314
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

Yeah it's well over a decade old
