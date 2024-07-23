From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.streamLayeredImage: add includeNixDB argument, expose conf and streamScript
Date: Tue, 23 Jul 2024 12:50:58 +0000
Message-ID: <308822.rc1688008996@nixpkgs.nixlore.dev>
In-Reply-To: <308822.rc1685972832@nixpkgs.nixlore.dev>
References: <308822@nixpkgs.nixlore.dev> <308822.rc1685972832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308822#discussion_r1688008996
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1105,7 +1111,7 @@ rec {
>              };
>              nativeBuildInputs = [ makeWrapper ];
>            } ''
> -          makeWrapper ${streamScript} $out --add-flags ${conf}
> +          makeWrapper $streamScript $out --add-flags $conf

Indeed, but to what end? Why was this change made?

If I had to pick between the two, isn't interpolation slightly better because it avoids polluting the environment and any possible clashes with `mkDerivation` internals?
