From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 20:50:18 +0000
Message-ID: <384099.c2683256149@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683256149
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm asking what the meta-package is for, but you have answered the opposite question, which is when when do package need exactly Nix stable.

I understand *that* -- our C++ API is explicitly unstable between major versions, so sure, packages depending on it need to pin specific versions. That's fine. We do this all the time in Nixpkgs.

The meta-package, to recap, is the alias that may be set to either Nix or Lix without breaking things. This is implicit in this PR current because all the remaining usages of `nix` do not show up in the list. I want to know what the contract is for when Nix or Lix should be used. I want a whitelist of when you can use either version, not a blacklist of when you can't.

This --- giving the meta-package the fresh name, given the implementations their own chosen names --- is standard practice in Nixpkgs and other distros. For example, we don't override `gcc` because we might use `clang`, we override `stdenv.cc`. Likewise, I made up the silly name `bintools` almost a decade ago to make clear it is not always GNU Binutils, but might be Apple cctools (or since then, also LLVM's tools, Mold, etc.).

And again, we have to understand what the interface that each possible implementation meets --- the metapackage needs an [*intensional*, not extensional definition](https://en.wikipedia.org/wiki/Extensional_and_intensional_definitions). It sounds like it would be the CLI, based on @RaitoBezarius's comment about someday making TVix implement it after all?
