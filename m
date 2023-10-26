From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 19:04:31 +0000
Message-ID: <263500.rc1373690605@nixpkgs.nixlore.dev>
In-Reply-To: <263500.patch.03170e3f52ca@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.patch.03170e3f52ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373690605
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

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
```

Drop pytest-runner, it is already patched out in `postPatch` and I would be surprised if it were used during `checkPhase`.

Also use `pytestCheckHook` instead of relying on the implicit call to `python setup.py test`.
