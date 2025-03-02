From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 18:59:37 +0000
Message-ID: <386440.rc1976693253@nixpkgs.nixlore.dev>
In-Reply-To: <386440.patch.8cb1bbd47d36@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev> <386440.patch.8cb1bbd47d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440#discussion_r1976693253
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytools/default.nix b/pkgs/development/python-modules/pytools/default.nix
> @@ -31,25 +32,20 @@ buildPythonPackage rec {
> [...]
> +    siphash = [ siphash24 ];
>    };
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    siphash24
> +  ];

```suggestion
  ] ++ optional-dependencies.siphash;
```
