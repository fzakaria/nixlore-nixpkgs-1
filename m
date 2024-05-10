From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Fri, 10 May 2024 08:39:25 +0000
Message-ID: <308157.rc1596462876@nixpkgs.nixlore.dev>
In-Reply-To: <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1596462876
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -29,10 +24,18 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
>    meta = with lib; {
>      description = "Python bindings for Oracle Berkeley DB";
>      homepage = "https://www.jcea.es/programacion/pybsddb.htm";
> -    license = with licenses; [ agpl3Only ]; # License changed from bsd3 to agpl3 since 6.x
> +    license = with licenses;
> +      [ agpl3Only ]; # License changed from bsd3 to agpl3 since 6.x

The comment is not really useful anymore. 

```suggestion
    license = licenses.agpl3Only;
```
