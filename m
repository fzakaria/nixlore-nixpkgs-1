From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-misc: replace ILP64 libs with LP64
Date: Mon, 20 Nov 2023 18:31:57 +0000
Message-ID: <268698.rc1399596178@nixpkgs.nixlore.dev>
In-Reply-To: <268698.rc1399471314@nixpkgs.nixlore.dev>
References: <268698@nixpkgs.nixlore.dev> <268698.rc1399471314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268698#discussion_r1399596178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -54,9 +48,32 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  # have to move things around to avoid import errors when loading the test
> +  preCheck = ''
> +    mv skmisc/loess/tests .
> +    mv skmisc skm
> +  '';

could do something like this.
```
  preCheck = ''
    export HOME="$(mktemp -d)"
    cp -a skmisc/loess/tests "$HOME"
    cd "$HOME"
  '';
```
it is different but not clear it is any better. setuptools has a flag `--inplace` that solved similar problems but that does not work when added to pypaBuildFlags (invalid arg)
