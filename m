From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: low-tech solution for removing hls plugins
Date: Fri, 29 Mar 2024 10:20:29 +0000
Message-ID: <296698.c2027030528@nixpkgs.nixlore.dev>
In-Reply-To: <296698@nixpkgs.nixlore.dev>
References: <296698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296698#issuecomment-2027030528
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think they changed the plugins from being separate cabal packages to being one cabal package with multiple components. That is a significant difference for use because now all of hls builds in one nix-derivation instead of dozens. I think this means that a) what you want to achieve is even easier: Simply disable the stan flag and then hls-stan-plugin won’t be build. However now the hls derivation depends directly on stan and we probably want to set that dependency to null.

Alas, it's not that simple: `./Setup configure` will still try to configure all components, including the ones we don't want to build, and complain about missing dependencies. There is an option to specify *one* component to be configured (and built) (see https://cabal.readthedocs.io/en/stable/setup-commands.html#runhaskell-setup-hs-configure), but we don't want to build just one either.

AFAICT the only way of completely removing a plugin and its dependencies (as is needed right now to fix `ghc92.haskell-language-server` in `haskell-updates` where `ormolu` doesn't build) would be to patch the cabal file and mark the undesired component as `buildable: False` (in addition to disabling the relevant flag and setting the dependency to `null`).
