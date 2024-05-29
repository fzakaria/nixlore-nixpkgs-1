From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg2tikz: 3.0.1 -> 3.1.0
Date: Wed, 29 May 2024 21:10:45 +0000
Message-ID: <315702.rc1619481015@nixpkgs.nixlore.dev>
In-Reply-To: <315702.patch.f6cf233cb91b@nixpkgs.nixlore.dev>
References: <315702@nixpkgs.nixlore.dev> <315702.patch.f6cf233cb91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315702#discussion_r1619481015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
> @@ -31,7 +32,14 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  pythonRelaxDeps = [
> +    "lxml"
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonRelaxDepsHook

This should be in `nativeBuildInputs`.
```suggestion
```
