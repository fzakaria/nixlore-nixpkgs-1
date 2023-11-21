From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Tue, 21 Nov 2023 03:09:42 +0000
Message-ID: <268633.rc1399977030@nixpkgs.nixlore.dev>
In-Reply-To: <268633.rc1399958781@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev> <268633.rc1399958781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#discussion_r1399977030
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -9,19 +16,19 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeCheckInputs = [ nose ];
>    checkPhase = ''
> -    nosetests --verbosity=3
> +    runHook preCheck
> +    ${python3.interpreter} -m unittest
> +    runHook postCheck
>    '';

Great!
