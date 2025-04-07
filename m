From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Mon, 07 Apr 2025 22:30:51 +0000
Message-ID: <396754.rc2032097268@nixpkgs.nixlore.dev>
In-Reply-To: <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032097268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  empy,
> +  fetchFromGitHub,
> +  lib,
> +  packaging,
> +  pytestCheckHook,
> +  python-dateutil,
> +  pyyaml,
> +  setuptools,

`lib` should always be in first.
Then, all inputs should follow in their order of apparition. So here, it would be:
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  
  # build-system
  setuptools,

  # dependencies
  distlib,
  empy,
  packaging,
  python-dateutil,
  pyyaml,

  # tests
  pytestCheckHook,
  versionCheckHook,
}:
```
