From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 28 Apr 2025 08:11:52 +0000
Message-ID: <388735.rc2063135626@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.4dfea7e0c0a4@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.4dfea7e0c0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2063135626
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # Test dependencies
> +  attrs,
> +  flax,
> +  jax,
> +  ml-collections,
> +  omegaconf,
> +  pydantic,
> +  torch,

Here is how I usually lay things out.
```
  lib,
  buildPythonPackage,
  fetchFromGitHub,

  # build-system
  hatch,

  # dependencies
  docstring-parser,
  rich,
  shtab,
  typeguard,
  typing-extensions,

  # tests
  attrs,
  flax,
  jax,
  ml-collections,
  omegaconf,
  pydantic,
  pytestCheckHook,
  torch,
```
