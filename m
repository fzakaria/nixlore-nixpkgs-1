From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydal: 20241204.1 -> 20250215.2
Date: Thu, 20 Feb 2025 14:01:55 +0000
Message-ID: <383632.rc1963623208@nixpkgs.nixlore.dev>
In-Reply-To: <383632.patch.5e7b18da59aa@nixpkgs.nixlore.dev>
References: <383632@nixpkgs.nixlore.dev> <383632.patch.5e7b18da59aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383632#discussion_r1963623208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
> @@ -5,24 +5,27 @@
> [...]
> +    hash = "sha256-FbykqwXXCse8CPD6Dm/w5I8lco5XWLH3BlJJtHuU8Vk=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  checkInputs = [ ] ++ lib.optionals (!pythonOlder "3.13") [ legacy-cgi ];

```suggestion
  build-system = [ setuptools ];

  nativeCheckInputs = [ pytestCheckHook ];

  checkInputs = lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
```
