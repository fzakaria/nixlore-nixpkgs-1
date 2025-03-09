From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Sun, 09 Mar 2025 02:21:59 +0000
Message-ID: <274836.c2708627901@nixpkgs.nixlore.dev>
In-Reply-To: <274836@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#issuecomment-2708627901
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to remove the CVE from `SDL_ttf`. The [CVE in question](https://nvd.nist.gov/vuln/detail/CVE-2022-27470) points to a [fix](https://github.com/libsdl-org/SDL_ttf/commit/db1b41ab8bde6723c24b866e466cad78c2fa0448) which doesn't apply, not because of some minor change, but because the code it touched doesn't exist in 2.0.11 at all. 

The accepted [fix to `SDL_ttf.c` in v2.0.19](https://github.com/libsdl-org/SDL_ttf/commit/db1b41ab8bde6723c24b866e466cad78c2fa0448) essentially fixes the types of the expression `pitch = width + alignment` before `pitch` is passed into `SDL_CreateRGBSurfaceWithFormatFrom`.


The [`SDL_ttf.c` in v2.0.11](https://github.com/libsdl-org/SDL_ttf/blob/3c4233732b94ce08d5f6a868e597af39e13f8b23/SDL_ttf.c) never assigns to any `pitch`, ever mentions `alignment`, and doesn't even use `SDL_CreateRGBSurfaceWithFormatFrom`. It _does_ use `SDL_CreateRGBSurface` however, but in all cases the fourth argument is a static literal. 

I also tried to run the repro in https://github.com/libsdl-org/SDL_ttf/issues/187 but it doesn't compile for SDL 1.2. ([error output](https://gist.github.com/pbsds/d220407c3cd910b90adc612d5cc98abe)).

I don't think this CVE ever would have been applied to SDL1 SDL_ttf if its version stopped at 1.x like all the other libraries.

Anyone against?
