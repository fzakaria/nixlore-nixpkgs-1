From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Mon, 11 Mar 2024 20:41:32 +0000
Message-ID: <286125.rc1520406215@nixpkgs.nixlore.dev>
In-Reply-To: <286125.rc1497293533@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.rc1497293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1520406215
X-GitHub-Login: phiadaarr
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

Since the author of nanobind chose to pin an exact version of robin_map via a submodule, I believe we should follow this  for nixpkgs and check out the exact version the author wants us to use.

I am not a CMake expert myself - therefore, I cannot easily help you debugging what is going on. I agree that it should be possible to point CMake to a different location than `ext/robin_map`. Sorry that I am not of much help here.
