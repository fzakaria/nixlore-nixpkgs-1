From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.telfhash: drop nose dependency
Date: Fri, 26 Jul 2024 23:53:04 +0000
Message-ID: <330005.rc1693696783@nixpkgs.nixlore.dev>
In-Reply-To: <330005.rc1693340879@nixpkgs.nixlore.dev>
References: <330005@nixpkgs.nixlore.dev> <330005.rc1693340879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330005#discussion_r1693696783
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
> @@ -34,11 +33,7 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  nativeCheckInputs = [ nose ];
> -
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  doCheck = false; # no tests

From what I can see there really is just no tests in the codebase, and @natsukium prefers that this is explicitely set
