From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Thu, 07 Dec 2023 00:11:59 +0000
Message-ID: <271597.c1843918796@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-1843918796
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be better to just expose a new mkDerivation helper (e.g. buildPyprojectPackage). I think within this context, it's simpler to expose the PEP-621terminology without having to compound it with the legacy behavior of buildPythonPackage.

As discussed on Matrix I don't like adding another function because:
- The naming is already confusing between `buildPythonPackage`/`buildPythonApplication`

  This would be even more murky with a third name thrown in the mix.

- This PR doesn't semantically change much, it just allows you to speak about Python dependencies specifically as opposed to explaining the Nix semantics explicitly like `propagatedBuildInputs`.

  `buildPythonPackage` has no real notion of Python dependencies which is a bit silly when you think about it.

- Python builds are converging on pyproject

  PEP-517 style builds are becoming the default in the Python ecosystem. It would be unfortunate if our default Python builder wasn't aligned with the default Python package formats.

- Optional dependencies

  Optional dependencies are currently "supported" by `buildPythonPackage` by the ad-hoc use of `passthru`.
  This PR makes `optional-dependencies` (setuptools calls this `extras`) an explicit concept known to `buildPythonPackage`.
  These are not new concepts, PEP-621 just gave them better more clear naming.
