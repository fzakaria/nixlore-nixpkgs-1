From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 22:24:25 +0000
Message-ID: <384099.c2683431423@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683431423
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm asking what the meta-package is for, but you have answered the opposite question, which is when when do package need exactly Nix stable.
> 
> I understand _that_ -- our C++ API is explicitly unstable between major versions, so sure, packages depending on it need to pin specific versions. That's fine. We do this all the time in Nixpkgs.
> 
> The meta-package, to recap, is the alias that may be set to either Nix or Lix without breaking things. This is implicit in this PR current because all the remaining usages of `nix` do not show up in the list. I want to know what the contract is for when Nix or Lix should be used. I want a whitelist of when you can use either version, not a blacklist of when you can't.
> 
> This --- giving the meta-package the fresh name, given the implementations their own chosen names --- is standard practice in Nixpkgs and other distros. For example, we don't override `gcc` because we might use `clang`, we override `stdenv.cc`. Likewise, I made up the silly name `bintools` almost a decade ago to make clear it is not always GNU Binutils, but might be Apple cctools (or since then, also LLVM's tools, Mold, etc.).

Not to pile up on @lf- comment which I think summarized it well. Let me rephrase how I understand the current situation.

We are defining the allow-list as a **fuzzy** set of capabilities which are made available via the CLI and possibly some "obvious" C++ API pieces that are fairly stable (even though the C++ API is unstable), we cannot say here's X, Y, Z. We aren ot at this step of the process. We want to get the ball moving, so we are proposing to start by the complementary of the disallow-list.

That complementary may be wrong for now, but we will refine it as we go and as we learn about the consumers of those ABI/APIs.

So to sum it up, we deem it **out of scope** to define this allow-list in this PR. I don't see why this should be a blocker for this PR, the status quo was *NO*thing, we are going to *SOME*thing, it's not *EVERY*thing yet, but if you care about it, we should be able to settle it in further PRs.

Thank you for your understanding.
