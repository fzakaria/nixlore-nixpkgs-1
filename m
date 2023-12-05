From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 05 Dec 2023 11:37:12 +0000
Message-ID: <272177.rc1415446751@nixpkgs.nixlore.dev>
In-Reply-To: <272177.patch.8d16281ba045@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev> <272177.patch.8d16281ba045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#discussion_r1415446751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -229,10 +249,10 @@ let
> [...]
>          pypaBuildHook
> -    )] ++ lib.optionals (format' == "wheel") [
> -      wheelUnpackHook
> -    ] ++ lib.optionals (format' == "egg") [
> -      eggUnpackHook eggBuildHook eggInstallHook
> +    )] ++ (
> +      unpackHooks
> +    ) ++ lib.optionals (format' == "egg") [

```suggestion
    )] ++ unpackHooks
      ++ lib.optionals (format' == "egg") [
```
