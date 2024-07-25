From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bdsim: init at 1.1.1
Date: Thu, 25 Jul 2024 09:11:35 +0000
Message-ID: <321910.rc1691114182@nixpkgs.nixlore.dev>
In-Reply-To: <321910.patch.5645ed1b6b20@nixpkgs.nixlore.dev>
References: <321910@nixpkgs.nixlore.dev> <321910.patch.5645ed1b6b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321910#discussion_r1691114182
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bdsim/default.nix b/pkgs/development/python-modules/bdsim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-BK1lzCwSu9NZZmTaSNyDWPm47bepaQmD0MrbaajDw1g=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
Could you use `build-system` instead of `nativeBuildInputs`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
