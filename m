From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kaleido Re-enable on Darwin
Date: Fri, 06 Sep 2024 17:00:22 +0000
Message-ID: <339876.rc1747449405@nixpkgs.nixlore.dev>
In-Reply-To: <339876.rc1746649915@nixpkgs.nixlore.dev>
References: <339876@nixpkgs.nixlore.dev> <339876.rc1746649915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339876#discussion_r1747449405
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -97,7 +97,11 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> -  passthru.tests.kaleido = callPackage ./tests.nix { };
> +  passthru.tests.kaleido = lib.optional stdenv.isLinux [
> +    callPackage
> +    ./tests.nix
> +    { }
> +  ];

Done. There's only one test, alas.

Thanks for the help.
