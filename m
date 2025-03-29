From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: mark darwin platforms as badPlatforms
Date: Sat, 29 Mar 2025 07:22:57 +0000
Message-ID: <392215.c2763207944@nixpkgs.nixlore.dev>
In-Reply-To: <392215@nixpkgs.nixlore.dev>
References: <392215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392215#issuecomment-2763207944
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream confirmed the issue and I will quote their reply here.

> The same problem is present on `FreeBSD` as well, the source of the issue is `libc++`'s removal of long-deprecated support for `std::char_traits<>` with non `*char*` types.
>
> See here for details:
https://releases.llvm.org/19.1.0/projects/libcxx/docs/ReleaseNotes.html#deprecations-and-removals

I would say it's a correctness issue in upstream code and I think it's better to wait for upstream to fix it.

> Mapnik looks working in [Homebrew](https://formulae.brew.sh/formula/mapnik#default) .

Following the clues I would guess they are not using `libc++`.
