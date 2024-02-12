From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.6.0 -> 5.12.1
Date: Mon, 12 Feb 2024 12:40:25 +0000
Message-ID: <287590.c1938605766@nixpkgs.nixlore.dev>
In-Reply-To: <287590@nixpkgs.nixlore.dev>
References: <287590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287590#issuecomment-1938605766
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I tried it in the past but the problem is `buildNpmPackage` doesn't support pnpm and there's no tooling to build pnpm projects in nixpkgs (or generally with nix since `pnpm2nix` is abandoned and doesn't work with modern pnpm at all). Ignoring the lockfile and replacing it with a new `package-lock.json` is not something I'm super comfortable with because I've seen test failures with minor and patch version updates in the past plenty of times, but maybe the risk is relatively low for transitive dependencies (and direct dependencies are pinned to exact versions in `package.json` in Prisma). What would you suggest?
