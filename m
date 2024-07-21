From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 17:53:13 +0000
Message-ID: <327955.rc1685785793@nixpkgs.nixlore.dev>
In-Reply-To: <327955.rc1685769937@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev> <327955.rc1685769937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#discussion_r1685785793
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dependencies = [ cffi ];
> +  nativeBuildInputs = [ python ];
> +  buildInputs = [ clingo ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/${python.sitePackages}/clingo/lib/"
> +    cp -Tr "${clingo}/lib" "$out/${python.sitePackages}/clingo/lib/"

Except that the wheel metadata now says

```
lib/python3.12/site-packages/clingo_cffi_system-5.5.0.post6.dist-info/
lib/python3.12/site-packages/clingo_cffi_system-5.5.0.post6.dist-info/LICENSE.md
lib/python3.12/site-packages/clingo_cffi_system-5.5.0.post6.dist-info/METADATA
lib/python3.12/site-packages/clingo_cffi_system-5.5.0.post6.dist-info/RECORD
lib/python3.12/site-packages/clingo_cffi_system-5.5.0.post6.dist-info/WHEEL
lib/python3.12/site-packages/clingo_cffi_system-5.5.0.post6.dist-info/top_level.txt
```
