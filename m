From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lockfiles bloat the Nixpkgs tarball
Date: Thu, 01 Aug 2024 07:54:51 +0000
Message-ID: <327064.c2262291757@nixpkgs.nixlore.dev>
In-Reply-To: <327064@nixpkgs.nixlore.dev>
References: <327064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327064#issuecomment-2262291757
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meanwhile the binary cache size only affects one entity

This is not true. Binary cache size growth is a problem that cost some users dearly.
There are plenty of places in the world (I've lived in some) where unmetered internet connections are impossible to get and bandwidth is expensive.

> You don't have such insights at eval time but, while convenient, that not a necessity.

It is a necessity to _statically_ reason about the dependency graph. Sure, you can write tooling that inspects derivation outputs, but that's another level of tooling complexity, and it makes it very expensive to scan a package tree.

Additionally I've never seen a convincing overrides story for any FOD packager.

I feel like we are sacrificing way too much about what makes Nix good with these hacks.
