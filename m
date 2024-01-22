From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Mon, 22 Jan 2024 23:52:11 +0000
Message-ID: <275195.rc1462564982@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1449174303@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1449174303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1462564982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "torchrl";
> +  version = "0.2.1";
> +  # When using the pyproject format, the build fails because the pyproject.toml file contains "unknown properties":
> +  # > ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: excludes, target-version, first_party_detection

I have opened a PR upstream (https://github.com/pytorch/rl/pull/1828) and fetched my patch to get the `pyproject` install working.
