From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Fri, 14 Mar 2025 16:38:42 +0000
Message-ID: <386495.c2725207376@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2725207376
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your understanding is correct, but at least sdl2-compat explicitly includes xlib headers in some of its own headers, which means that xlib should be propagated.

The `SDL2/SDL_syswm.h` holds information about the underlying backend used by SDL. I think that if an app tries to read this information then it breaks the abstraction and relies on the backend being present, so it should declare it in its `buildInputs`.
