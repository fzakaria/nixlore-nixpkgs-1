From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 00:49:43 +0000
Message-ID: <325279.rc1667822747@nixpkgs.nixlore.dev>
In-Reply-To: <325279.patch.dfd941f9a2c5@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev> <325279.patch.dfd941f9a2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#discussion_r1667822747
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupysql-plugin/default.nix b/pkgs/development/python-modules/jupysql-plugin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # using pypi archive which includes pre-built assets
> +  src = fetchPypi {
> +    pname = "jupysql_plugin";
> +    inherit version;
> +    hash = "sha256-kuaKknbc00nLGwCUsULgUFT52yoptUH2mnUyGYbYYKk=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
Could you use `build-system` and `dependencies` for future refactoring of the python package?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
