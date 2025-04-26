From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 18:01:07 +0000
Message-ID: <402066.c2832488408@nixpkgs.nixlore.dev>
In-Reply-To: <402066@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066#issuecomment-2832488408
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pygame` is in the build failures - this looks bad, no?

I can't reproduce it on my machines, `python3Packages.pygame` builds both on `x86_x64-linux` and `aarch64-linux`.

> Looking at the logs, libxmp is missing from some dependents now - should it go into propagation or be explicitly listed?

`libxmp`, `libgme`, and `wavpack` are only listed in `Requires.private` of `SDL2_mixer.pc` so in principle they shouldn't be propagated but `sdl2_mixer-config.cmake` searches for `libxmp` and `wavpack` anyway. I moved them to `propagatedBuildInputs`.
