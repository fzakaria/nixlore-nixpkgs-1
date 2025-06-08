From: "0xdsqr" <0xdsqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 19:05:07 +0000
Message-ID: <414837.rc2134800563@nixpkgs.nixlore.dev>
In-Reply-To: <414837.rc2134780429@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.rc2134780429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134800563
X-GitHub-Login: 0xdsqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-config-hook.sh
> @@ -0,0 +1,89 @@
> [...]
> +
> +bunConfigHook() {
> +    echo "Executing bunConfigHook"
> +
> +    # Use a constant HOME directory
> +    local home_dir
> +    home_dir=$(mktemp -d)
> +    export HOME="$home_dir"

Is this the right convention? (Still learning.) With or without it, I’ve been running into the following issue:

```bash
> Using Bun temp directory: /build/.home/.bun-tmp
> bun install v1.2.14 (6a363a38)
> error: bun is unable to write files to tempdir: AccessDenied
```

Yarn doesn’t use `writableTmpDirAsHomeHook`, it just sets `HOME` to a temporary directory directly using `export HOME=$(mktemp -d)`.  NPM does something similar by setting `export HOME="$TMPDIR"` in its config hook.

In my case, I’m using `writableTmpDirAsHomeHook`, which sets `HOME` and then creates a `.bun-tmp` directory inside it. The hook itself is working: it's creating a directory at `$NIX_BUILD_TOP/.home`, which resolves to `/build/.home`. Bun is trying to create its temp directory inside that, at `/build/.home/.bun-tmp`.

But right now, bun still throws a permission error when trying to write to that path. Essentially. I need to do some more research on this on the bun and nix side. I'm going to try the forceing of it to humor my self, but i'd like to follow standards.
