From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Mon, 20 Nov 2023 08:36:27 +0000
Message-ID: <268633.rc1398812252@nixpkgs.nixlore.dev>
In-Reply-To: <268633.patch.c5a900825e8b@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev> <268633.patch.c5a900825e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#discussion_r1398812252
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -9,19 +18,18 @@ buildPythonPackage rec {
> [...]
> +    ${python3.interpreter} -m unittest
> +    runHook postCheck
>    '';
>  
>    meta = with lib; {
>      description = "DEAP is a novel evolutionary computation framework for rapid prototyping and testing of ideas.";
>      homepage = "https://github.com/DEAP/deap";
>      license = licenses.lgpl3;

```suggestion
    license = licenses.lgpl3Plus;
```
https://github.com/DEAP/deap/blob/ed7f04d330880839c11e4e624566c9fa616181bb/deap/__init__.py#L1-L6
