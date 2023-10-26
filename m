From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 19:37:34 +0000
Message-ID: <263500.rc1373728288@nixpkgs.nixlore.dev>
In-Reply-To: <263500.rc1373690605@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.rc1373690605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373728288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -16,7 +16,12 @@ buildPythonPackage rec {
> [...]
>  
> +  postConfigure = ''
> +    cython keyutils/_keyutils.pyx
> +  '';
> +
>    buildInputs = [ keyutils ];
> +  nativeBuildInputs = [ cython ];
>    nativeCheckInputs = [ pytest pytest-runner ];

The package has a native module that it tries to import. While running the tests it currently looks at the source package, not the built one.

The solution is to delete the source package before running the tests.

```
  preCheck = ''
    rm -rf keyutils
  '';
```
