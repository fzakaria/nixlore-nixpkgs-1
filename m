From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sat, 02 Nov 2024 18:25:46 +0000
Message-ID: <352976.rc1826642834@nixpkgs.nixlore.dev>
In-Reply-To: <352976.rc1826637037@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev> <352976.rc1826637037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1826642834
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -54,7 +54,7 @@ buildPythonPackage rec {
>      msgpack
>    ];
>  
> -  pytestFlagsArray = [ "$out/${python.sitePackages}/numcodecs" ];
> +  preCheck = "cd $out";

Yeah, I kind of agree - but just went with what some other packages did. They already had that `preCheck = "cd $out"` in there. Without any going back.

I was wondering whether the pytestCheckHook might need some setting for this oddity instead?

But I must admit I don't really understand why the tests are only available in `$out` anyway. Why are they not in the source or what's going on here at all?
