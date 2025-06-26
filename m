From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 17:37:35 +0000
Message-ID: <420257.c3009253281@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#issuecomment-3009253281
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, i just went through packages depending on `SDL2_sound`:
- `SDL2_compat` (as passthru test, trivial to remove)
- `narsil`, a fork of angband, which does not enable `SDL2_sound` support (see the [defaullt-disabled upstream cmake flag](https://github.com/NickMcConnell/NarSil/blob/86e7efd58452382b55e8e8d3d865082dd9797383/CMakeLists.txt#L14) and our build: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/na/narsil/package.nix#L41, we don't even use cmake for it...
- `angband`, analogous to narsil: https://github.com/angband/angband/blob/9e64a6268bd8798f778b1ba39f45576e09e7cd69/CMakeLists.txt#L14

We probably either want to fix `angband`/`narsil` or drop `SDL2_sound`.

Don't get me wrong: fixing `SDL2_sound`to be nice and shiny is not wrong! And for now we might want to keep it around to provide an update path for packages still relying on `SDL_sound` (`dosbox`, `asc`, `gltron`). But ultimately, this package is dated.
