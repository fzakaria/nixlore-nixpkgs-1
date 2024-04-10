From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mido: fix build with new python3.pkgs.packaging version
Date: Wed, 10 Apr 2024 09:41:54 +0000
Message-ID: <302477.rc1559153145@nixpkgs.nixlore.dev>
In-Reply-To: <302477.patch.69e52531fa78@nixpkgs.nixlore.dev>
References: <302477@nixpkgs.nixlore.dev> <302477.patch.69e52531fa78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302477#discussion_r1559153145
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mido/default.nix b/pkgs/development/python-modules/mido/default.nix
> @@ -30,6 +30,11 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "packaging~=23.1" "packaging"
> +  '';

Use `pythonRelaxDepsHook` in `nativeBuildInputs` and `pythonRelaxDeps = [ "packaging" ]` instead.
