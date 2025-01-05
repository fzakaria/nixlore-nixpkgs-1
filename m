From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 15:45:51 +0000
Message-ID: <370992.c2571668149@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#issuecomment-2571668149
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will investigate further, we might need to do a more advanced substitution. I wasn't aware that it wasn't producing riscv64 binaries. Just looked like it was succeeding.

it seems like a weird build. I think buildPhase builds the 3rd party `luamake` and then `luamake` is run in `postBuild` and then builds the thing. perhaps moving `luamake` into its own package and then making the `buildPhase` build the language server. tho no idea if `luamake` can be setup to for cross targets.
