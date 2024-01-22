From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Mon, 22 Jan 2024 22:33:38 +0000
Message-ID: <275195.rc1462499453@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1430931140@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1430931140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1462499453
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +, pyyaml
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "torchrl";
> +  version = "0.2.1";
> +  format = "setuptools";

As mentioned in the comment, the `pyproject.toml` contains "unknown properties" which cause the nix build to crash if we set the format to `pyproject`.
