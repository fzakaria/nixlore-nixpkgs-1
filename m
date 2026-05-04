From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 04 May 2026 09:37:01 +0000
Message-ID: <376299.c4369911188@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-4369911188
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find anything similar posted in this PR, so reposting it for visibility

> When updating the packages, I noticed that it would sometimes provide two different hashes for the nodeModules derivation (https://github.com/limwa/nix-t3code/commit/56d37547e7267120c098b41f1d9b31f31d4c9798 and https://github.com/limwa/nix-t3code/commit/aa0d9651bd706b756468ab5b4292421c2614e908), which makes the derivation non-deterministic.
> 
> I downloaded the two `nodeModules` results and saw this:
> 
> ```
> ❯ diff -r result-ojy result-ist
> Only in result-ist/node_modules/.bun/update-browserslist-db@1.2.3+044c74c876d36fc3/node_modules/.bin: browserslist
> ```
> 
> If I were to guess, I would say that this is happening because `browserslist` depends on `update-browserslist-db`, and `update-browserslist-db` declares a peer dependency on `browserslist`. And so, when Bun is generating the package-local `.bin` directory for `update-browserslist-db`, sometimes it links the peer binary `browserslist -> ../browserslist/cli.js`, sometimes it skips it.
> 
> I still don't know of a possible workaround... 
> 
> EDIT: looks like there is a fix available upstream, still in a PR (https://github.com/oven-sh/bun/pull/29014). Using the `hoisted` linker appears to work though.

*Originally posted in https://github.com/NixOS/nixpkgs/pull/510466#issuecomment-4367539513*
