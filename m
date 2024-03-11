From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: move the list of supportedSystems from `pkgs/top-level/release.nix` to `lib/systems/doubles.nix`
Date: Mon, 11 Mar 2024 20:48:57 +0000
Message-ID: <295083.c1989418438@nixpkgs.nixlore.dev>
In-Reply-To: <295083@nixpkgs.nixlore.dev>
References: <295083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295083#issuecomment-1989418438
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's funny -- the replacement, `nixpkgs#lib.systems.flakeExposed` doesn't solve the thing because it's too large, including what I'd say are exotic platforms with tenuous support in Nix. 

On the maybe list, but you're likely to have a lot of compilation to do:

* armv7l-linux
* i686-linux
* riscv64-linux

On the will it work list:

* armv6l-linux
* mipsel-linux
* armv5tel-linux
* powerpc64le-linux

What flake users really want, and what I want this string for, is hot binary caches so that `nix run` and friends work in a decent amount of time. That's just the `builtOnNixosHydra` list.
