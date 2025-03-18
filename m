From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Tue, 18 Mar 2025 16:24:26 +0000
Message-ID: <386495.c2733899531@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2733899531
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some context about these: https://github.com/libsdl-org/sdl12-compat/blob/35ef746cf1a4fde8c442dc92fe9b18c3f90d7855/include/SDL/SDL_opengl.h#L51 Turns out SDL_compat does explicitly use GL headers.

This is an optional include file and if a package uses it then it should declare OpenGL in its dependencies. This is also the position of the SDL contributors: <https://github.com/libsdl-org/sdl2-compat/issues/405#issuecomment-2718192850>.

> Surprisingly many packages use that include and just expect GL to be there.

If a package uses it and does not depend on libGL then it's a problem with the derivation. Failures like these were expected.
