From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sat, 10 Aug 2024 07:56:00 +0000
Message-ID: <327653.c2280132184@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2280132184
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce `test-fs-readv` and `test-fs-readv-sync` test failures on x86_64-darwin (see https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2251926462) without Nix sandbox. Not sure what the actual issue is, my completely unfounded guess is that it is caused by different SDK versions being used for x86_64-darwin and aarch64-darwin. Unfortunately, currently I don’t have the compute power on MacBook or time to set up Hackintosh to find the root cause.

That said, *these tests were failing before changes in this PR* (they were disabled before and we revert that in d7f46fbb5c40e7e9a165adf4f82669ae35c5b055), so I’m adding them to the list of disabled tests for x86_64-darwin.
