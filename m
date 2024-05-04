From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.casa-formats-io: refactor
Date: Sat, 04 May 2024 21:01:34 +0000
Message-ID: <309039.rc1590146832@nixpkgs.nixlore.dev>
In-Reply-To: <309039@nixpkgs.nixlore.dev>
References: <309039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309039#discussion_r1590146832
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -32,18 +32,21 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "cython==" "cython>="
> +      --replace "numpy>=2.0.0rc1" "numpy"

```suggestion
      --replace "numpy>=2.0.0rc1" "numpy" \
      --replace-fail '"--strict-markers", ' ""
```

A resolution for the failing reproject build is to remove strict-markers flag from pyproject.toml
