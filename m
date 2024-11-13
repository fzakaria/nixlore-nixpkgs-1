From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyramid-multiauth: fix build
Date: Wed, 13 Nov 2024 13:41:54 +0000
Message-ID: <355630.rc1840302577@nixpkgs.nixlore.dev>
In-Reply-To: <355630.patch.816904329c52@nixpkgs.nixlore.dev>
References: <355630@nixpkgs.nixlore.dev> <355630.patch.816904329c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355630#discussion_r1840302577
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyramid-multiauth/default.nix b/pkgs/development/python-modules/pyramid-multiauth/default.nix
> @@ -19,17 +20,20 @@ buildPythonPackage rec {
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
>  
>    propagatedBuildInputs = [ pyramid ];
>  
>    nativeCheckInputs = [ unittestCheckHook ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
If possible.
