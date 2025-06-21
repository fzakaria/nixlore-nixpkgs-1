From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Sat, 21 Jun 2025 11:03:49 +0000
Message-ID: <418439.c2993522255@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-2993522255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which would be no more cross-correct and really worse since `stdenv.targetPlatform` is evil.

Getting target into the mix is definitely worse than combining build and host.

You're also right to point out that pairings of platforms (usually build and host) are necessary.

So my initial thought about `dev` was a red herring. If it's part of the build process and not part of the host output closure - usually `out` or `bin`, then it belongs in `dev`. That's fine. The multiple outputs feature exists for the purpose of dropping unneeded things from the closure.

Instead (and there's probably a better way to phrase this), this seems to violate an (undocumented) contract of `lib.getExe` and `mainProgram`: it returns a path to a program that isn't for the host platform!

So by allowing this kind of usage of `getExe`, we are creating a hazard similar to `strictDeps = false;`.

This seems to suggest that we have a purpose for a distinct function that does something similar but for the build platform, e.g. `lib.getBuildExe`.
