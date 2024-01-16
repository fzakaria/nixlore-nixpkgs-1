From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.asn1tools: disable failing tests
Date: Tue, 16 Jan 2024 12:24:17 +0000
Message-ID: <281313.rc1453355843@nixpkgs.nixlore.dev>
In-Reply-To: <281313.patch.ed829b9ed8e3@nixpkgs.nixlore.dev>
References: <281313@nixpkgs.nixlore.dev> <281313.patch.ed829b9ed8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281313#discussion_r1453355843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
> @@ -42,14 +46,19 @@ buildPythonPackage rec {
> [...]
>  
> -
>    pythonImportsCheck = [
>      "asn1tools"
>    ];
>  
> +  disabledTests = [
> +    # https://github.com/eerimoq/asn1tools/issues/167

```suggestion
    # assert exact error message of pyparsing which changed and no longer matches
    # https://github.com/eerimoq/asn1tools/issues/167
```
