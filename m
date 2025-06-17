From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 17:37:25 +0000
Message-ID: <416177.c2981231479@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2981231479
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help and testing @06kellyjac @limwa.

> Probably easiest to skip all vsock related tests.

I agree, I pushed another commit that disables [all VSOCK-related tests I could find](https://github.com/search?q=repo:denoland/deno+vsock+path:test&type=code)

> For safety, I think the unit tests can remain disabled entirely in x86_64-linux

Also agree, I think we are covered as long as one Linux and one Darwin platform runs the majority of tests.

> For those interested in debugging the unit tests on x86_64-linux, here is the backtrace of one SIGSEGV crash. My hypothesis at the moment is that this might be some kind of race condition, where two tests initialize a JSRuntime at the same time

> Found this: https://github.com/denoland/rusty_v8/issues/1381
And this: https://github.com/denoland/deno_core/issues/1091

Thank you so much, although there is not much I can add to this. I added those links as comments next to the line that disables the tests for `x86_64-linux` though.
