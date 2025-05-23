From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Fri, 23 May 2025 11:14:24 +0000
Message-ID: <320528.c2904095982@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2904095982
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we must do some profiling to know which lines are the worst hitters and where we need to optimize the most.

Thought this is a nice place to mention this.

Nix master and hopefully Nix 2.30 will have support for call stack sampling profiling (see https://github.com/NixOS/nix/pull/13220). It should already be useful for the purposes of profiling nixpkgs eval at scale. The stack trace doesn't yet include the package name in `derivationStrict` calls, but hopefully that is something we could work on without skewing the eval too much.

I encourage interested parties to give that feature a try and see what you can dig up.
