From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Fri, 19 Jul 2024 17:34:15 +0000
Message-ID: <326819.c2239733629@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2239733629
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another day of big rebuilds later, I am back with the following results (relative to before all the "disable shadowstack hardening flag" commits):
* The pcre failure remains, which I have worked around by disabling the JIT.
* The llvm failure remains and, in accordance with prior reports, is worked around by disabling shadow stack.
* It seems that the lix failure is caused by Boost coroutines, as a trivial example using them crashes too, and is worked around by disabling shadow stack. (This may not warrant testing again after the 2.91 release, since Boost coroutine usage was replaced by C++20 coroutines.)
* The postgresql_16 mystery failure reproduces outside of `pkgsExtraHardening`, so it probably can be ignored for now here.

Given the nature of the observed failures (Boost coroutines and JITs), I have performed some additional builds, which are summarized below.
* nix predictably crashes during its tests too (interestingly at a later phase than lix), and works when disabling shadow stack.
* luajit, nodejs, openjdk, pypy and spidermonkey all build successfully without additional workarounds.

Furthermore, I have observed binaries in the following packages to start without shadow stack, even though it has not been explicitly disabled: ffmpeg, luajit, nodejs, nsncd, openjdk, spidermonkey. I'm not sure to what extent this is fully intentional (for example, ffmpeg lacks the required note on a random assortment of libraries, nsncd itself doesn't have it (possibly because rustc doesn't set it?), openjdk links against gnutls which doesn't have the note; luajit, nodejs and spidermonkey lacking the note I assume to be intentional).
