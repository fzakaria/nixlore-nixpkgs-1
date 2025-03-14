From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Fri, 14 Mar 2025 17:02:51 +0000
Message-ID: <386495.c2725262965@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2725262965
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `SDL2/SDL_syswm.h` holds information about the underlying backend used by SDL. I think that if an app tries to read this information then it breaks the abstraction and relies on the backend being present, so it should declare it in its `buildInputs`.

you might be right. But the goal is to create a drop-in replacement. if sdl2 has a passthrough that sdl2-compat does not have, things potentially break in build. Such as SDL_compat would. Yes, this might well be considered improper packaging/handling of this. But my take is to do whatever it takes to keep compatibility as a drop-in replacement, and make a followup dropping the questionable passthrough.
