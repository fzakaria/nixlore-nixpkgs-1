From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isa-l: 2.31.0 -> 2.31.0-unstable-2024-04-25 to fix compilation on aarch64-darwin
Date: Wed, 23 Oct 2024 09:32:02 +0000
Message-ID: <350167.c2431484709@nixpkgs.nixlore.dev>
In-Reply-To: <350167@nixpkgs.nixlore.dev>
References: <350167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350167#issuecomment-2431484709
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about `python3Packages.isal` and `python3Packages.aiohttp-fast-zlib` on `aarch64-darwin` though ?

It's a pity they fail to build. However, since `python3Packages.isal` depends on `isa-l` and `python3Packages.aiohttp-fast-zlib` depends on `python3Packages.isal` (the latter through `nativeCheckInputs`), they are already marked broken on the `master` branch since `isa-l` fails to build there. This PR introduces no new build failures.

Still, the cause of the `python3Packages.isal` build failure on `aarch64-darwin` is worth investigating.
