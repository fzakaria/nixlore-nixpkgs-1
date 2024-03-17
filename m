From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncpg: fix build and bump minimum Python version
Date: Sun, 17 Mar 2024 23:00:45 +0000
Message-ID: <294645.rc1527635247@nixpkgs.nixlore.dev>
In-Reply-To: <294645.patch.234ff5845581@nixpkgs.nixlore.dev>
References: <294645@nixpkgs.nixlore.dev> <294645.patch.234ff5845581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294645#discussion_r1527635247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
> @@ -23,6 +24,12 @@ buildPythonPackage rec {
>    # sandboxing issues on aarch64-darwin, see https://github.com/NixOS/nixpkgs/issues/198495
>    doCheck = postgresql.doCheck;
>  
> +  propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = lib.optionals (pythonOlder "3.11") [
```
