From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Thu, 02 May 2024 20:02:13 +0000
Message-ID: <306959.c2091455336@nixpkgs.nixlore.dev>
In-Reply-To: <306959@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#issuecomment-2091455336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These should be moved to native build input ("make" dependencies):
> guile, chromaprint, help2man, flex, jq (why is this needed?), lilv

`nativeBuildInputs` are orthogonal concept to “make” dependencies (used e.g. in Arch pkgbuild). Actually, Nix does not distinguish between build and runtime dependencies explicitly – every store path referenced in the build output is considered a runtime dependency.

The distinction between `nativeBuildInputs` and `buildInputs` is about what platform the packages should execute on, and the distinction is only important in the context of cross-compilation.

> serd/sord/sratom/lilv are only needed at build time (lilv is used in tests), regardless if that says "runtime dependencies". They are used as "runtime dependencies" by a tool that gets compiled and used during tests, but they are not linked into the main Zrythm binary.

Then `checkInputs` would be suitable. But that requires `doCheck = true` to be included so `buildInputs` might be best option for now.
