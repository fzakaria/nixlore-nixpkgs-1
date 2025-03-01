From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nix-heuristic-gc
Date: Sat, 01 Mar 2025 21:43:33 +0000
Message-ID: <386184.c2692433531@nixpkgs.nixlore.dev>
In-Reply-To: <386184@nixpkgs.nixlore.dev>
References: <386184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386184#issuecomment-2692433531
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't try to use the in-repo `default.nix` - that's just meant as a convenience for development, and we really want nixpkgs to be as self-contained as possible.

nix-heuristic-gc just links against Nix as a library, so we probably want whatever value of `NIX_SYSTEM` is used for that system's `nix` package (i.e. what is used to build the `libstore` that we'll be dynamically linking against).. and I'm guessing this is the relevant part: https://github.com/NixOS/nixpkgs/blob/5290d344576192df1decd6b288c0969637071c7d/pkgs/tools/package-management/nix/common.nix#L202
