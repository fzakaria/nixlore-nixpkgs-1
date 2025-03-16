From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Sun, 16 Mar 2025 08:17:21 +0000
Message-ID: <390310.r2688567525@nixpkgs.nixlore.dev>
In-Reply-To: <390310@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#pullrequestreview-2688567525
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple notes:
Commits: this PR should be 2 commits. One adding you to the maintainer list, one adding sdl3-ttf. They should be titled `maintainers: add charain` and `sdl3-ttf: init at 3.2.0`

You are using github as a source. This is completely fine. It then might make sense to do `nix-update-script` too, so the bot can automatically update this package.

You are using a `enableTests` override. Previous SDL and SDL_ttf packages had such an override mostly because darwin kept breaking. If the tests pass on darwin, there is no need for that override field. If they are breaking on darwin, then set a default accordingly.

cmake: you are using cmake with gnu autotools backend. Might make sense to add `ninja` to nativeBuildInputs.

meta: maybe consider adding `pkgConfigModules` field and add pkg-config validation to passthru?

buildInputs: the darwin additional inputs look a bit funny, did you test this?
