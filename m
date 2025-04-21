From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 21 Apr 2025 12:04:33 +0000
Message-ID: <318226.c2818280220@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2818280220
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sielicki I think these two messages reflect the knowledge we've had at the moment:

- https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693744252
- https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254491401

We sought how other projects (cmake, vcpkg, connan) approach this problem but cut the search short and went for paparodeo's patch as interim solution to cross issues. I don't think we were aware of `CMAKE_SYSTEM_IGNORE_PREFIX_PATH` which seems relevant. A PR removing the patch, while keeping the build-host separation behave correctly, would be welcomed by all parties?

As you bring this up, I'll start listing some side considerations again:

- our approach to configuring CMake (wlog) is poorly compatible with dev shells,
  - e.g. because we don't separate input configuration from `CMAKE_INSTALL_*_PATH`s,
  - and because it's cumbersome to teach IDEs about our variables (I'm fine with `compile_commands.json`, but at some point I had to deal with people insisting on using VScode, and on making it "windows-like", whatever that means),
  - as we're moving towards `__structuredAttrs`, we're getting less compatible with `direnv`.
  - I think the way to approach this is by implementing a Vcpkg-like UX: accumulate all dependency configuration and flags (other than `*INSTALL*`) in a toolchain file instead of in environment variables.
- mutable `source` directory leads to `/source/build/` references in `-g` debug flags, breaking source listings
-
