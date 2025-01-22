From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 19:32:18 +0000
Message-ID: <370750.c2608099561@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2608099561
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick tip for testing:

```
( PREFIX="$PWD#legacyPackages.x86_64-linux.tests.stdenv.hooks.no-broken-symlinks"; nix eval --json "$PREFIX" | jq --arg prefix "$PREFIX" -cr 'paths(strings) | join(".") | $prefix + "." + .' | nix build --keep-going --no-link --print-out-paths --stdin )
```
