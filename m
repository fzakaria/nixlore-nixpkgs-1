From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Mon, 20 Nov 2023 16:27:22 +0000
Message-ID: <268633.rc1399457574@nixpkgs.nixlore.dev>
In-Reply-To: <268633.rc1398810613@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev> <268633.rc1398810613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#discussion_r1399457574
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -9,19 +18,18 @@ buildPythonPackage rec {
> [...]
> -    nosetests --verbosity=3
> +    runHook preCheck
> +    ${python3.interpreter} -m unittest
> +    runHook postCheck
>    '';
>  
>    meta = with lib; {
>      description = "DEAP is a novel evolutionary computation framework for rapid prototyping and testing of ideas.";

Wonder how that was merged before haha
