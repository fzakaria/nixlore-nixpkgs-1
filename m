From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `srcOnly` does not work with `stdenvAdapters` which set `env.NIX_CFLAGS_COMPILE`
Date: Thu, 17 Jul 2025 20:45:25 +0000
Message-ID: <269539.c3085419331@nixpkgs.nixlore.dev>
In-Reply-To: <269539@nixpkgs.nixlore.dev>
References: <269539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269539#issuecomment-3085419331
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that triggers this issue is `__structuredAttrs = true`, as is the case with `pkgs.git` now.

In the case of adapters, the problem is that when `srcOnly` creates the new source derivation, the adapter tries to set something in `env` which `srcOnly` also sets on the top level because of `drvAttrs`.

In the case of `__structuredAttrs`, `drvAttrs` will contain the original `env` attribute set as well as the top level members `mkDerivation` passes to `builtins.derivation`.
