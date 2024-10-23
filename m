From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 07:11:12 +0000
Message-ID: <350654.rc1812023637@nixpkgs.nixlore.dev>
In-Reply-To: <350654.patch.6f3c4aabc11b@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.patch.6f3c4aabc11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1812023637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -4,16 +4,20 @@
> [...]
>  
> -rustPlatform.buildRustPackage rec {
> +python3Packages.buildPythonPackage rec {
>    pname = "ruff";
>    version = "0.7.0";
> +  format = "pyproject";
> +
> +  disabled = python3Packages.pythonOlder "3.7";

```suggestion
```

This is not that helpful, especially if it's 3.7.
