From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchhg: use `lib.extendMkDerivation` and support `<pkg>.overrideAttrs`
Date: Tue, 08 Jul 2025 18:11:30 +0000
Message-ID: <423539.r2998652569@nixpkgs.nixlore.dev>
In-Reply-To: <423539@nixpkgs.nixlore.dev>
References: <423539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423539#pullrequestreview-2998652569
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not work how you think it works. If you try to `overrideAttrs` this with a new hash, it won't work. I still don't fully understand why, but this is the first thing I tried, and it took me a long time to figure out that while `hash` was being updated, `outputHash` wasn't. I think it's because the fixed point is evaluated twice with different functions, once with the original hash, resulting in the first `outputHash`, and then a second time, updating the `hash` but not the `outputHash`. Fixing this requires changes to how `extendMkDerivation` works that I don't have the time to figure out how to do.

Please add a minimal test. It's possible I'm wrong and it was something else entirely, but I think you'll find this to be the case (and it will also ensure whatever you finally end up with works correctly).
