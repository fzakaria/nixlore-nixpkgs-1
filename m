From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking pkg-config provides
Date: Fri, 13 Jan 2023 03:18:32 +0000
Message-ID: <295047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295047
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

The world really needs to know which distro package provides which pkg-config package. This is important because pkg-config package names are the defacto way to refer to C / "foreign" libraries in a distro-agnostic way, and we generally want upstream package managers to use them vs more ad-hoc methods.

This would be really good for upstream language-based tools, our lang2nix tools, really everybody.

In https://github.com/repology/repology-updater/issues/1309, the Repology maintainer @AMDmi3 has kindly offered:

> If you propose to publish pkgconfig names for nix\[pkgs\] (and I suppose use these to map pkgconfig files to package names for all other repos), that should be easy to implement in repology.

That sounds amazing!

**Goal**

We should have

1. Something like a `meta.pkg-config` field, which is either a single string or list of strings
2. Some sort of setup hook or separate test derivation that verifies the package, when built, indeed provides this pkg-config `.pc` file.

-----

CC @dcbaker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295047
