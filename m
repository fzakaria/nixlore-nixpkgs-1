From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 07:41:36 +0000
Message-ID: <348010.c2408443115@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#issuecomment-2408443115
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to check: We really want it for the host platform here, not the build platform? That’s kinda screwed up.

@emilazy When compiling natively, `buildPlatform` == `hostPlatform`, so there shouldn't be any issues.

However when cross-compiling, you can see that the configuration scripts rely on `uname` a lot to make architectural build decisions:
- https://github.com/git/git/blob/ef8ce8f3d4344fd3af049c17eeba5cd20d98b69f/config.mak.uname
- https://github.com/git/git/blob/ef8ce8f3d4344fd3af049c17eeba5cd20d98b69f/config.mak.dev

In these cases we _want_ the configuration script to think that we're building for the `host` platform. From what I could gather there's no way to override this other than swapping in a mock `uname`.

> That’s kinda screwed up.

Don't get me wrong, this is definitely a nasty hack and ideally upstream would make it possible to explicitly set the `host` platform. Though on the other hand it's kind of neat that you can just throw in a mock host-based `uname` and not have to worry about patching configuration scripts.
