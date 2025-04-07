From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Mon, 07 Apr 2025 21:52:59 +0000
Message-ID: <384531.c2784714194@nixpkgs.nixlore.dev>
In-Reply-To: <384531@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#issuecomment-2784714194
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, sdl image falls back to using STB image for png and jpeg, when the lib are not provided, which is a security nightmare.

If I understood the code correctly then STB is actually preferred and it's the libs that are used as a fallback when it's disabled – see [here](https://github.com/libsdl-org/SDL_image/blob/release-3.2.4/src/IMG_png.c#L31). I've tried building it with `libpng` in `buildInputs` and it doesn't end up being linked to unless I explicitly disable the STB backend. I'm not familiar with STB security issues but if they're notable then I think the defaults should be changed upstream.
