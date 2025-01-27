From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.rocblas
Date: Mon, 27 Jan 2025 22:07:51 +0000
Message-ID: <376930.c2616999391@nixpkgs.nixlore.dev>
In-Reply-To: <376930@nixpkgs.nixlore.dev>
References: <376930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376930#issuecomment-2616999391
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should follow the strategy recommended here: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2612476366, except applying it to `rocblas` instead of the tests for `libcxx`, which are fixed already. Quoting that post directly:

> In the meantime perhaps you can get the tests to stop passing --target or redirect their standard error or something. Maybe with a really hacky wrapper over the wrapper.

Another strategy I am trying to implement is patching/overriding `stdenv` to remove that problematic warning from https://github.com/NixOS/nixpkgs/pull/323869 only for those derivations where it causes issues.

It would be greatly appreciated if anybody could produce a functioning workaround, since I myself can only very sporadically spend time on this issue right now.
