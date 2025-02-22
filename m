From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydal: 20241204.1 -> 20250215.2
Date: Sat, 22 Feb 2025 14:59:25 +0000
Message-ID: <383632.rc1966530060@nixpkgs.nixlore.dev>
In-Reply-To: <383632.patch.5e7b18da59aa@nixpkgs.nixlore.dev>
References: <383632@nixpkgs.nixlore.dev> <383632.patch.5e7b18da59aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383632#discussion_r1966530060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
> @@ -3,26 +3,30 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  checkInputs = [ ] ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];

```suggestion
  checkInputs = lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
```
