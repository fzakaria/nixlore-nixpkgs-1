From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optax: don't propagate jaxlib to avoid collisions
Date: Sat, 10 Feb 2024 16:04:52 +0000
Message-ID: <287793.c1937051567@nixpkgs.nixlore.dev>
In-Reply-To: <287793@nixpkgs.nixlore.dev>
References: <287793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287793#issuecomment-1937051567
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps` make the [distinction](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#overview-ssec-stdenv-dependencies-overview) between `nativeBuildInputs` and `buildInputs` strict. So if `jaxlib` is required for the build to succeed and already resides in `buildInputs`, moving it to `nativeBuildInputs` would likely break the build for missing libraries.
