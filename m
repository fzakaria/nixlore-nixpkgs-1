From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 14:26:26 +0000
Message-ID: <327955.rc1685751495@nixpkgs.nixlore.dev>
In-Reply-To: <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1685751495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  dependencies = with python3Packages; [ cffi ];
> +  nativeBuildInputs = [ python3 ];
> +  buildInputs = [ clingo ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/${python3.sitePackages}/clingo/lib/"
> +    cp -Tr "${clingo}/lib" "$out/${python3.sitePackages}/clingo/lib/"

And reference the generic `python` attribute instead.

```suggestion
    mkdir -p "$out/${python.sitePackages}/clingo/lib/"
    cp -Tr "${clingo}/lib" "$out/${python.sitePackages}/clingo/lib/"
```
