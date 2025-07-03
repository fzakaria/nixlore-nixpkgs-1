From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Thu, 03 Jul 2025 20:15:14 +0000
Message-ID: <421992.c3033508061@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3033508061
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.1.7 is super buggy (and overlaying this is a struggle because of npm deps), would be super handy to get this merged.

**Edit**: A pr review produced the same build problem on my system 😢 

```console
 nixpkgs-review pr 421992
-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=1 master:refs/nixpkgs-review/0 pull/421992/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 13, done.
remote: Counting objects: 100% (13/13), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 7 (delta 5), reused 1 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (7/7), 1.28 KiB | 1.28 MiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]          master                 -> refs/nixpkgs-review/0
 * [new ref]             refs/pull/421992/merge -> refs/nixpkgs-review/1
$ git worktree add /home/deftdawg/.cache/nixpkgs-review/pr-421992/nixpkgs 0e49acfea9aa63a74d0b342399f228fa8c2ce714
Preparing worktree (detached HEAD 0e49acfea)
HEAD is now at 0e49acfea Merge e791617cc5292324ae0dca9d56563b5824e097d2 into dcfcf0d20dcc7c2382c480cc88ef91b1bb31a369

$ nix build --file /nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/deftdawg/.cache/nixpkgs-review/pr-421992/nixpkgs nixpkgs-overlays=/tmp/tmpjtlwb3hg' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/deftdawg/.cache/nixpkgs-review/pr-421992/nixpkgs --argstr nixpkgs-config-path /tmp/tmpc_952h1b.nix --argstr attrs-path /home/deftdawg/.cache/nixpkgs-review/pr-421992/attrs.nix
error: builder for '/nix/store/v1avc7s01vls04k3nrpccyhmkkdw8zrr-gemini-cli-0.1.9.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zb270ilz3wcsw1zcyjhw3iawjfzjlnlh-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/9ay2d2ahzj2l1nbi2ikrgsx2ydyx60nm-npm-deps/package-lock.json
       > Setting npm_config_cache to /nix/store/9ay2d2ahzj2l1nbi2ikrgsx2ydyx60nm-npm-deps
       > Installing dependencies
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/ws failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/9ay2d2ahzj2l1nbi2ikrgsx2ydyx60nm-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run:
         nix log /nix/store/v1avc7s01vls04k3nrpccyhmkkdw8zrr-gemini-cli-0.1.9.drv
error: 1 dependencies of derivation '/nix/store/hd9fggm1kxm6myqvxccl7154ywwpq3bd-review-shell.drv' failed to build
```

**Edit 2**: Same error with `nix profile install github:marleypowell/nixpkgs/e791617cc5292324ae0dca9d56563b5824e097d2#gemini-cli` on both X86_64 and Darwin_aarch64
