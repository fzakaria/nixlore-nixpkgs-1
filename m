From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 19 Feb 2025 08:38:11 +0000
Message-ID: <377696.c2667920549@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#issuecomment-2667920549
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so looking at Limine's build process, either `CC_FOR_TARGET` has to be able to build _every desired target **without any flags**,_ or `clang` on the `PATH` has to not generate a warning when being passed `-target`. This means that an unwrapped `clang` toolchain has to be the default on the `PATH`, and there don't appear to be any options to set that `clang`'s location through an environment variable. If we want different flags for each target when using `--enable-all`, then we cannot be setting `CC_FOR_TARGET`.

Except the unwrapped clang can't find the C runtime libraries, so configure aborts before any of that can get checked. At this point, I'm tempted to just put up with the warning and cut the first line from each toolchain file. Or I suppose we can patch the script to accept a different clang.

I'm not sure if `--enable-all` is really worth it.
