From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: set enableParallelChecking = false
Date: Wed, 06 Dec 2023 09:19:08 +0000
Message-ID: <272438.c1842490038@nixpkgs.nixlore.dev>
In-Reply-To: <272438@nixpkgs.nixlore.dev>
References: <272438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272438#issuecomment-1842490038
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I do not think this is a concurrency bug in Nix -- I think it's likely a concurrency bug in the *test apparatus*.

I'm fine with passing along this info to upstream, but in general I think that having our tests be deterministic is more important than helping upstream troubleshoot concurrency bugs in their *test suite*.  If there were any sign  that this was a concurrency bug in Nix itself (there is not) that would be a different story.

If a test is specifically designed to test concurrency (like the `libuv` test suite) it won't need `enableParallelChecking` and will spawn concurrent processes even with only one core available.

Frankly our `enableParallelChecking` flag is an opportunistic (and impure!) speed boost that should take a back seat to predictability.  It's great when it works, but when it doesn't work we should just turn it off and not waste time fighting with it.
