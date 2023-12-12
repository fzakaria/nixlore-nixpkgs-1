From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] HaskellPackages.PortMidi: fix ALSA plugins load path
Date: Tue, 12 Dec 2023 19:17:13 +0000
Message-ID: <273757.c1852658668@nixpkgs.nixlore.dev>
In-Reply-To: <273757@nixpkgs.nixlore.dev>
References: <273757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273757#issuecomment-1852658668
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. It may be a bit more complex, though:

> This mechanism is kind of unusual and not too useful, since it only works for `ghcWithPackages`.
>

I thought `ghcWithPackages` would be the standard way to consume Haskell packages in a reproducible way, so I solved the issue for it. What other ways of consuming Haskall packages from `nixpkgs` did you have in mind? They can probably also be supported because you can get the environment variables for a given Haskell package by looking at its `passthru.processEnv`.

> My suggestion would be to patch `PortMidi`, so that it falls back to a hardcoded `alsa-plugins`-based path if `ALSA_PLUGINS_PATH`.

`PortMidi` does not control the ALSA plugin load paths as this is done by `alsa-lib`. And `alsa-lib` can't be just patched to point to `alsa-plugins` since it's a dependency of `alsa-plugins`.

Please see https://github.com/NixOS/nixpkgs/issues/6860 for more information on this (known for a long time but still not really fixed) ALSA issue. As can be seen there, the options people currently use rely on either setting shell environment variables (as I did), or adapting the ALSA configuration accordingly.

> This has the additional benefit that the user can still override the variable to whatever they like.

You're right. This should have been overridable as it is in other packages fixed for ALSA. Changed that.
