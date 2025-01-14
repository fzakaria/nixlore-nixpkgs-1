From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 14 Jan 2025 09:44:11 +0000
Message-ID: <367229.c2589453808@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2589453808
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latest commit ([d458fc2](https://github.com/NixOS/nixpkgs/commit/d458fc237cfc4da70f2dad7e291199d88c1b202f)) sometimes fails to build for me. It passes on the second run. The history test is also known to be flaky in [fish-shell/fish-shell#8789](https://github.com/fish-shell/fish-shell/issues/8789). Maybe we could disable it?
>
> (`nix build --rebuild` can be used to test rebuild even with path existing.)
> `fish> pexpects/history.py..FAILED (5207 ms)`
>
> Another thing I noticed is that, the default output `out` also contains `man`, `pkgconfig`, which can be split into `man` and `dev` outputs. But the benefit is quite small, because they are only <5% of the total size. They are previously packaged as is, so I don't have strong opinion about it.

I've been rebuilding in a loop, but didn't get any failure so far. It may depend on hardware, many of these tests seem to be flaky and can time out on machines with heavy load. I think we can just disable the test.
