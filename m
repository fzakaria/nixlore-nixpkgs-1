From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rstcheck-core: 1.2.1 -> 1.2.2
Date: Mon, 16 Jun 2025 21:43:10 +0000
Message-ID: <417327.rc2150945887@nixpkgs.nixlore.dev>
In-Reply-To: <417327.patch.126d8cdd2cb4@nixpkgs.nixlore.dev>
References: <417327@nixpkgs.nixlore.dev> <417327.patch.126d8cdd2cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417327#discussion_r2150945887
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck-core/default.nix b/pkgs/development/python-modules/rstcheck-core/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rstcheck-core";
> -  version = "1.2.1";
> +  version = "1.2.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```

And remove:

```
    ++ lib.optionals (pythonOlder "3.9") [
      importlib-metadata
      typing-extensions
];
```
