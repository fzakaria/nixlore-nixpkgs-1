From: "nhey" <nhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Wed, 07 Feb 2024 09:24:33 +0000
Message-ID: <266467.rc1481161622@nixpkgs.nixlore.dev>
In-Reply-To: <266467.rc1452765065@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.rc1452765065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1481161622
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

I've packaged this for my own needs and just came across this PR which appears to have stalled.

> why is this necessary?

Flax has depended on orbax-checkpoint since 0.6.9. I see that the corresponding tests are disabled, but there is a "runtime dependency check" that fails building Flax without it.
https://github.com/google/flax/blob/48f3a70449ac6dd34b2189fa7934ca9594363a27/CHANGELOG.md?plain=1#L133
