From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camset: init at 0-unstable-2023-05-20
Date: Sun, 09 Feb 2025 22:56:03 +0000
Message-ID: <380744.rc1948260433@nixpkgs.nixlore.dev>
In-Reply-To: <380744.r2604481556@nixpkgs.nixlore.dev>
References: <380744@nixpkgs.nixlore.dev> <380744.r2604481556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380744#discussion_r1948260433
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camset/default.nix b/pkgs/development/python-modules/camset/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  wrapGAppsHook3,
> +  lib
> +}:
> +
> +python312Packages.buildPythonPackage rec {
> +  name = "camset";
> +  version = "0.0.1";
> +  src = fetchFromGitHub {

```suggestion
  pname = "camset";
  version = "0.0.1";
  pyproject = true;

  src = fetchFromGitHub {
```
Where do you take the version from? Please read https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.
