From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.streamLayeredImage: add includeNixDB argument, expose conf and streamScript
Date: Tue, 23 Jul 2024 13:27:48 +0000
Message-ID: <308822.rc1688065647@nixpkgs.nixlore.dev>
In-Reply-To: <308822.rc1685972832@nixpkgs.nixlore.dev>
References: <308822@nixpkgs.nixlore.dev> <308822.rc1685972832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308822#discussion_r1688065647
X-GitHub-Login: yorickvP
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

Having `streamScript` and `conf` in the environment instead of interpolated means we can use `.overrideAttrs (o: { streamScript = ... })` to override the stream script, and `.conf` to extract the conf to use for something else.
In practice, this means I won't have to parse it out of the buildCommand anymore.
