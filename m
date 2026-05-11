From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Mon, 11 May 2026 20:45:28 +0000
Message-ID: <387010.c4425038370@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-4425038370
X-GitHub-Login: Doridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that this also breaks builds on some downstream packages.

I got hit by  the chain of: `immich -> immich-machine-learning -> python3Packages.aiocache -> redisTestHook`

See aiocache here referring it: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/development/python-modules/aiocache/default.nix

And anything using `redisTestHook` will be able to hit this race, given `valkey` is actually used for these tests: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/re/redisTestHook/package.nix


For now, I have overridden the `aiocache` package to set `doCheck = false` to avoid this issue.
