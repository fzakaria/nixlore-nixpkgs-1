From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Tue, 18 Mar 2025 15:26:45 +0000
Message-ID: <386495.c2733671734@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2733671734
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some context about these: https://github.com/libsdl-org/sdl12-compat/blob/35ef746cf1a4fde8c442dc92fe9b18c3f90d7855/include/SDL/SDL_opengl.h#L51
Turns out SDL_compat does explicitly use GL headers. Surprisingly many packages use that include and just expect GL to be there. I am happy to fix these, but i am no longer certain killing the propagatedBuildInputs was the correct decision. At least this is out of the mass-rebuild path, so these breaks all only have minor impact.
