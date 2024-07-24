From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.streamLayeredImage: add includeNixDB argument, expose conf and streamScript
Date: Wed, 24 Jul 2024 14:01:13 +0000
Message-ID: <308822.rc1689876813@nixpkgs.nixlore.dev>
In-Reply-To: <308822.rc1685972832@nixpkgs.nixlore.dev>
References: <308822@nixpkgs.nixlore.dev> <308822.rc1685972832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308822#discussion_r1689876813
X-GitHub-Login: roberth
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

We may switch `conf` to the `nix2container` format in the future.
