From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Just: 1.26.0 -> 1.28.0
Date: Sat, 01 Jun 2024 08:09:56 +0000
Message-ID: <316156.c2143353914@nixpkgs.nixlore.dev>
In-Reply-To: <316156@nixpkgs.nixlore.dev>
References: <316156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316156#issuecomment-2143353914
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The two failures seem related to the just cache, not sure if new or known
> 
> ```
>        > install flags: PREFIX=/nix/store/k5sn9r08zwhfzdglkb6h5k8dawg9lzmk-aba-0.8.0 MANIFEST_OPTS=--frozen\ --locked\ --profile=release INSTALL_OPTS=--no-track install
>        > cargo build  --frozen --locked --profile=release
>        >     Finished release [optimized] target(s) in 0.15s
>        > cargo install --no-track --frozen --locked --profile=release --root "/nix/store/k5sn9r08zwhfzdglkb6h5k8dawg9lzmk-aba-0.8.0" --path .
>        >   Installing aba v0.8.0 (/build/source)
>        >     Finished release [optimized] target(s) in 0.22s
>        >   Installing /nix/store/k5sn9r08zwhfzdglkb6h5k8dawg9lzmk-aba-0.8.0/bin/aba
>        >    Installed package `aba v0.8.0 (/build/source)` (executable `aba`)
>        > warning: be sure to add `/nix/store/k5sn9r08zwhfzdglkb6h5k8dawg9lzmk-aba-0.8.0/bin` to your PATH to be able to run the installed binaries
>        > error: I/O error in cache dir `/homeless-shelter/.cache/just`: Permission denied (os error 13)
>        For full logs, run 'nix log /nix/store/bbif83z14sdj4vhs6c4qxpa9p7gpx7yf-aba-0.8.0.drv'.
> ```

Ohh, so the tmpdir to cache dir change is not limited to tests, good to know.

I don't know what's the best action here:
- Add `XDG_CACHE_HOME` variable to affected packages.
- Somhow convince just to fall back to using a regular tmpdir on permission issues. This would be nice if it could be upstreamed, but I am unsure how probable is that `~/.cache` is not writable.
- Revert the patch introducing this change.
