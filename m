From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Sun, 18 Aug 2024 13:47:05 +0000
Message-ID: <311171.rc1720981780@nixpkgs.nixlore.dev>
In-Reply-To: <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev> <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#discussion_r1720981780
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
> @@ -1,39 +1,101 @@
> [...]
>  
>    preConfigure = ''
>      patchShebangs ./src/
>    '';
>  
> +  postInstall = lib.optionalString withPythonBindings ''
> +    mkdir -p $python/lib
> +    mv $out/lib/python3.11/ $python/lib/.

This needs to be made to work with arbitrary python versions.
