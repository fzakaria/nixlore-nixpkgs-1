From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Mon, 12 Aug 2024 19:17:33 +0000
Message-ID: <331795.c2284739657@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2284739657
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ve confirmed that `ffmpeg_{4,6,7}-full` all build successfully on `aarch64-darwin` after this change.

Great!

> The build is consistently ~3 s faster with NInja:

3s isn't that much, but let's stop the bike shedding here. chromaprint is quite deep down the dependency chain thus bringing in ninja to the build closure (which it most likely is already in) is not a big problem.

> I can remove it if you really don’t like it, but I think it’s a clear improvement to use a more tightly‐scoped, faster build tool that has better semantics. The CMake developers themselves have even [considered changing the default](https://gitlab.kitware.com/cmake/cmake/-/issues/23449).

Hopefully this do come true someday.
