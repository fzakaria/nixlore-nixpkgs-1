From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Tue, 21 May 2024 06:02:39 +0000
Message-ID: <313278.rc1607689630@nixpkgs.nixlore.dev>
In-Reply-To: <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev> <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#discussion_r1607689630
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  physac,
> +  raygui,
> +  lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "raylib-python-cffi";
> +  version = "5.0.0.2";

```suggestion
  version = "5.0.0.2";
  pyproject = true;
```
Could you add `pyproject = true` to avoid the legacy build?

> When unset, the legacy setuptools hooks are used for backwards compatibility.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
