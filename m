From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.leb128: fix build
Date: Mon, 12 Aug 2024 22:29:34 +0000
Message-ID: <334249.rc1714433461@nixpkgs.nixlore.dev>
In-Reply-To: <334249.patch.edd2b5e185a5@nixpkgs.nixlore.dev>
References: <334249@nixpkgs.nixlore.dev> <334249.patch.edd2b5e185a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334249#discussion_r1714433461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leb128/default.nix b/pkgs/development/python-modules/leb128/default.nix
> @@ -1,24 +1,28 @@
> [...]
>  
> +  build-system = [ setuptools ];
> +
>    nativeCheckInputs = [ pytestCheckHook ];
> +
>    pythonImportsCheck = [ "leb128" ];
>  
>    meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/mohanson/leb128/releases/tag/v${version}";
```
