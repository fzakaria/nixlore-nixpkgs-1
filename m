From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 07 May 2024 06:31:46 +0000
Message-ID: <290715.c2097547227@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2097547227
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand what you are saying. I am looking at:

https://github.com/NixOS/nixpkgs/blob/6de580d56cb7fa273fa689a415a42fd48c897875/pkgs/build-support/node/fetch-npm-deps/default.nix#L150-L206

And I'm seeing that `prefetch-npm-deps` is accepting two arguments, `package-lock.json` and the output directory. I also inspected an example output of `prefetch-npm-deps` in `uivonim.npmDeps`, and I saw a very non-trivial file layout, that looks to me like it imitates how `npm` expects to find it's deps installed in it's cache directory. See:

https://github.com/NixOS/nixpkgs/blob/6de580d56cb7fa273fa689a415a42fd48c897875/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh#L75-L84

If I'll try to explain my previous comment in comparison to the npm ecosystem, it'll be summarized like this:
- The `buildNpmPackage` function isn't designed with a `fetchNpmRegistry` equivallent to `fetchPnpmRegistry`, but rather it uses a `prefetch-pnpm-deps` program written especially for NixOS.
- Using a `fetchPnpmRegistry` would require IFD due to evaluating the lock file to get all the hashes.
- Using a `fetchPnpmRegistry` (requires IFD) or writing a `prefetch-pnpm-deps` program (equivalent to `prefetch-npm-deps`) is pretty hard, and requires learning the layout of the cache directory that `pnpm install --frozen-lockfile --ignore-script` produces.
