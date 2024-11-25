From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build go module with pnpm deps
Date: Mon, 25 Nov 2024 00:02:54 +0000
Message-ID: <358844.c2496431880@nixpkgs.nixlore.dev>
In-Reply-To: <358844@nixpkgs.nixlore.dev>
References: <358844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358844#issuecomment-2496431880
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really must, you can set `env.pnpmDeps` and `env.pnpmRoot`, since IIRC `env.*` is always propagated. (or do some hacking around with adding `pnpmConfigHook` only to the main package and not the FOD).
This is very much just a hack. I agree that this should be more composable.

A part of https://github.com/NixOS/nixpkgs/pull/353526 might address this because it changes how the builder args are automatically inherited. It needs more work and maybe it needs to be split up into multiple PRs...
