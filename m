From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pillow-jpls: refactor
Date: Sat, 18 May 2024 19:15:56 +0000
Message-ID: <312713.rc1605884466@nixpkgs.nixlore.dev>
In-Reply-To: <312713.patch.362c7c7fc077@nixpkgs.nixlore.dev>
References: <312713@nixpkgs.nixlore.dev> <312713.patch.362c7c7fc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312713#discussion_r1605884466
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpls/default.nix b/pkgs/development/python-modules/pillow-jpls/default.nix
> @@ -32,48 +33,54 @@ buildPythonPackage rec {
> [...]
> -  dontUseCmakeConfigure = true;
> +  pypaBuildFlags = [
> +    "-C"
> +    "cmake.args='--preset=sysdeps'"
> +  ];
>  
> -  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +  checkInputs = [ pytestCheckHook ];

nit: should be refactored to `nativeCheckInputs`
