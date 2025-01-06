From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hatch patches break hatch build?
Date: Mon, 06 Jan 2025 05:25:43 +0000
Message-ID: <371347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371347
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If you install the hatch package and try to build a package that uses hatchling, the wrong hatchling is used, leading to incorrect package builds, and preventing some packages from being uploaded to pypi.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install hatch from nixpkgs.
2. Create a hatch package. `hatch new temp` should be good enough.
3. Open the `pyproject.toml` file and change `build-system.requires` to `["hatchling~=1.27.0"]`
4. Build the package with `hatch build -c` from inside the package directory.
5. Check the metadata version in the built package: `tar -xf dist/temp-0.0.1.tar.gz 'temp-0.0.1/PKG-INFO' -O | grep Metadata-Version`

## Expected behavior

The version should be 2.4, because that is the version used by hatchling 1.27.0, but instead it is 2.3, and this will prevent the package from being uploaded to PyPI because PyPI now forbids `License-Expression` to be set with `Metadata-Version` less than 2.4.

## Additional context

Running strace reveals that hatchling is being loaded from the nix store, in my case `/nix/store/xvi3zndl6rdc77f9ppj05hngnrwcamwl-python3.12-hatchling-1.25.0/`, instead of a build virtual environment.

What's supposed to happen, is that `hatch`, like any other PEP-517 builder, is supposed to create a virtual environment containing the pypi packages from `build-system.requires` and invoke the build backend specified by `build-system.build-backend` within that virtual environment to build the package. I suspect the Nix patches to hatch or one of its dependencies are causing the virtual environment to be skipped, which likely results in problems for other build backends besides hatchling. I'd expect if the virtual environment were being created and used correctly, it would override whatever is in the nix store, and I'd be using a version of hatchling that satisfies the dependencies from the pyproject.toml file.

Creating a virtual environment with `python -m venv` (I used the Python 3.13 package from nixpkgs), activating it, and installing hatch with `pip install hatch`, works as expected.

I didn't figure out which patch is responsible and I don't really know how hatch implements the PEP-517 builder so I don't know if it's the hatch patches that cause the problem or a patch to one of the dependencies.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.712148.edf04b75c13c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

nixos-unstable is only used for inkscape.

## Notify maintainers

@onny

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371347
