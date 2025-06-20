From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 01:22:21 +0000
Message-ID: <417811.c2989546591@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2989546591
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should `--numprocesses=1` and/or `meta.broken = isLinux && isAarch64` be added to the base package or the overridden package?

No and no. Test collection is breaking on aarch64-Linux, probably due to a missing package that's used in the tests. That doesn't mean the package is broken. ~~In fact, we had it building and running fine (via the vectorcode tests) already.~~ I can't confirm that. Could you run nixpkgs-review on the closed #417720? The outcome of that should determine whether to mark this as broken.

ADDED: Getting the tests to work in 0.6.3 originally required a fair bit of work. Testing 1.0.x needed different supporting libraries and settings. I'm not surprised you're having test issues in certain conditions. You may want to peruse the diff in https://github.com/NixOS/nixpkgs/pull/412528/commits/61265017a39b23227a8502fbfcdfce6b509f18e7 again in case something was missed.
