From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 02 Apr 2025 07:16:15 +0000
Message-ID: <393386.c2771552828@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2771552828
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quite a few packages now fail to build against `SDL2` attribute as `libX11` is not propagated, like:
> 
>     * `love`: `/nix/store/nhq38i6s7zyhaa4l9csp5d1f1hyfzdqa-sdl2-compat-2.32.52-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory`
> 
>     * `xonotic`: [xonotic: add missing xorg.libX11 depend #395378](https://github.com/NixOS/nixpkgs/pull/395378)
> 
>     * `darkplaces`: [darkplaces: add missing xorg.libX11 depend #395329](https://github.com/NixOS/nixpkgs/pull/395329)
> 
> 
> I think at least `libX11` should still be propagated.

I am aware of the libX11 drop , we had discussed it extensively and came to the conclusion to drop it in https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2733930854. Things breaking to this are almost exclusively (near-)leaf packages (only exception is ffmpeg and that one is fine, it didn't break). In the upcoming staging-next cycle i'll go through all build logs and look for the error about missing X11 headers and open PRs to fix them. That worked reasonably well on the SDL1 equivalent of this breakage.
