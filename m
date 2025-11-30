From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Sun, 30 Nov 2025 09:52:37 +0000
Message-ID: <419046.c3592407018@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#issuecomment-3592407018
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although it's now in that same repo, IMO there could be some value in keeping a discrete package available.

Unfortunatelly, I can't test compilation on darwin platforms (is there an easy way to emulate that on `x86_64-linux` NixOS systems?).

I would avoid creating a dedicated package for `edid-decode`, but instead try to expand the build recipe for `v4l-utils` so that it also builds on darwin platforms, with everything removed that does *not* build on darwin (something like `if stdenv.buildPlatform.isDarwin ...`).

From what I tried, `v4l-utils` seems to build fine with dependencies `udevCheckHook`, `libbpf`, `udev`, `alsa-lib` and `libGLU` removed (however, tested on `x86_64-linux` only).  Is that enough to build it on darwin platforms?  Can you try that, or otherwise reduce the current list of dependencies (and meson feature options) until it builds on darwin?  I'd be happy to review a pull request, abeit I cannot test builds on darwin.
