From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 07 May 2024 07:13:52 +0000
Message-ID: <290715.c2097608085@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2097608085
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we vendor `pnpm-lock.yaml`, it is a yaml file which we can't parse without converting it to json first. We either need IFD again, or we need to vendor the lock file in a Nix-friendly format. But I would argue that for the latter approach, it would be better to have some kind of `pnpn2nix` tool.



> You don't have to vendor the lock file necessarily, or do generation.
> `buildNpmPackage` doesn't do either of those things. The way it works is by fetching a lock file individually first. The only thing you have to do is say what the hash is.
> It fetches the lock file individually first, gets the dependencies, and then fetches the entire repo in a new derivation.

This is basically the approach of `fetchPnpmDeps` too, minus the fact that we use `pnpm` here instead of having a custom fetcher tool (see https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/node/fetch-npm-deps)
