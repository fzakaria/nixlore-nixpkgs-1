From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pillow-jpls: refactor
Date: Sat, 18 May 2024 22:49:41 +0000
Message-ID: <312713.rc1605907981@nixpkgs.nixlore.dev>
In-Reply-To: <312713.patch.362c7c7fc077@nixpkgs.nixlore.dev>
References: <312713@nixpkgs.nixlore.dev> <312713.patch.362c7c7fc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312713#discussion_r1605907981
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpls/default.nix b/pkgs/development/python-modules/pillow-jpls/default.nix
> @@ -32,48 +33,56 @@ buildPythonPackage rec {
> [...]
> -  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
> -  checkInputs = [
> -    pytestCheckHook
> -  ];
> -  # prevent importing from build during test collection:
> +  checkInputs = [ pytestCheckHook ];

I think something's not right here?
