From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luv: 1.48.0-2 -> 1.50.0-1
Date: Fri, 28 Mar 2025 21:16:40 +0000
Message-ID: <393966.c2762541597@nixpkgs.nixlore.dev>
In-Reply-To: <393966@nixpkgs.nixlore.dev>
References: <393966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393966#issuecomment-2762541597
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One test failed, but it doesn't look like a fail to me, because «Uncaught Error» is exactly what is expected by the test: https://github.com/luvit/luv/blob/ec4185f98209d5e5cf96885ab126d4c2a26dfaa9/tests/test-work.lua#L123. Maybe tests were ran not exactly as they should be.

No, It's wrong. A different test failed: **not ok** 117 tty - tty normal. I think tty isn't available in chrooted build environment. If I remove test-tty.lua, then all tests passed. If I run tests without build environment (in nix develop shell), they are all passed.
