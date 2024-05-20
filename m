From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pillow-jpls: refactor
Date: Mon, 20 May 2024 08:22:23 +0000
Message-ID: <312713.rc1606426958@nixpkgs.nixlore.dev>
In-Reply-To: <312713.rc1605907981@nixpkgs.nixlore.dev>
References: <312713@nixpkgs.nixlore.dev> <312713.rc1605907981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312713#discussion_r1606426958
X-GitHub-Login: fabaff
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

Looks like that my fixup went wrong.
