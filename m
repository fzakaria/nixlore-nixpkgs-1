From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyperf: 2.6.1 -> 2.6.2
Date: Mon, 13 Nov 2023 16:16:01 +0000
Message-ID: <267236.rc1391339137@nixpkgs.nixlore.dev>
In-Reply-To: <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev> <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236#discussion_r1391339137
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
> @@ -1,30 +1,26 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -      name = "fix-pythonpath-in-tests.patch";
> -      url = "https://github.com/psf/pyperf/commit/d373c5e56c0257d2d7abd705b676bea25cf66566.patch";
> -      hash = "sha256-2q1fTf+uU3qj3BG8P5otX4f7mSTnQxm4sfmmgIUuszA=";
> -    })
> +  nativeBuildInputs = [
> +    setuptools-scm

Do we really need setuptools-scm?
https://github.com/psf/pyperf/blob/3f54b5de86402a996b59f82ccf81b289de251dc4/pyproject.toml#L26
