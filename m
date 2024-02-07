From: "nhey" <nhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Wed, 07 Feb 2024 16:11:19 +0000
Message-ID: <266467.rc1481732821@nixpkgs.nixlore.dev>
In-Reply-To: <266467.rc1452765065@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.rc1452765065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1481732821
X-GitHub-Login: nhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -43,6 +44,7 @@ buildPythonPackage rec {
>      jax
>      msgpack
>      numpy
> +    orbax-checkpoint

Yes. Using a recent master-branch commit the following fails.
```nix
{ pkgs ? import (builtins.fetchTarball {
    # master Feb 07 2024
    url = "https://github.com/NixOS/nixpkgs/archive/f184fb390100057b21f344aca55ee6d6c8883184.tar.gz";
  }) {}
}:
pkgs.mkShell { buildInputs = [ pkgs.python311 pkgs.python311.pkgs.flax ]; }
```
 I haven't looked into what changed. I assume it's something in the python infrastructure.
