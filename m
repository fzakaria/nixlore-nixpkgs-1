From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sun, 04 May 2025 19:14:13 +0000
Message-ID: <403805.c2849373439@nixpkgs.nixlore.dev>
In-Reply-To: <403805@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#issuecomment-2849373439
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfsch @emilazy @raphaelr FYI, Updating to premake 5.0.0-beta6 breaks compilation of zeroad:
```sh
Premake args:  --with-system-cxxtest --with-system-nvtt --with-system-mozjs --bindir=/nix/store/lcqfzr8ghrkp144
fn679i1m9k1840g9j-0ad-0.27.0/bin --libdir=/nix/store/lcqfzr8ghrkp144fn679i1m9k1840g9j-0ad-0.27.0/lib/0ad --with
out-tests
** Warning: gmake2 has been renamed to gmake. Use gmake to generate makefiles instead.
Premake action 'gmake' is no longer supported by pyrogenesis, use 'gmake2'
Example: 'premake5 --file=build/premake/premake5.lua gmake2'
ERROR: Premake failed
```

This looks like an issue in the embedded pyrogenesis code. You all made recent changes to the zeroad derivation, so you're better-equipped to patch this there.
