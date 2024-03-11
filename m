From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Mon, 11 Mar 2024 22:38:00 +0000
Message-ID: <286125.rc1520505725@nixpkgs.nixlore.dev>
In-Reply-To: <286125.rc1497293533@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.rc1497293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1520505725
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wjakob";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-MkbdjUL9ZC/JVBCSCgNLqTObISczPhJtDKKOSa85gmA=";
> +    fetchSubmodules = true;

> Since the author of nanobind chose to pin an exact version of robin_map via a submodule, I believe we should follow this for nixpkgs and check out the exact version the author wants us to use.

This is subjective, but my impression of the philosophy of nixpkgs was to remove vendored dependencies wherever possible---as nixpkgs is a means of dependency specification itself, to keep software up to date, and to avoid the maintenance burden of keeping multiple versions around. For example, every python package ignores the canonical ways of specifying dependencies (`requirements.txt`, `pyproject.toml`, etc.) by necessity since multiple versions of the same python package conflict. From a user perspective, this decision makes tracking and manipulating dependencies (e.g. overriding, overlaying) transparent. Of course, the trade-off is that updates to dependencies can break parents, but generally nixpkgs skews heavily in favor of keeping software up to date.

On more practical note, the [pinned version](https://github.com/Tessil/robin-map/tree/68ff7325b3898fca267a103bad5c509e8861144d) is exactly the [latest version](https://github.com/Tessil/robin-map/releases/tag/v1.2.1) on nixpkgs and future breakage seems unlikely. However, I also don't see a compelling reason to overlay robin-map, so I agree that this is not a blocker.

> Sorry that I am not of much help here.

No worries! Apologies myself for the noise :p
