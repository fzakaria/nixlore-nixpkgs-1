From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdos: init at 8
Date: Sat, 18 May 2024 23:11:59 +0000
Message-ID: <312710.c2119026110@nixpkgs.nixlore.dev>
In-Reply-To: <312710@nixpkgs.nixlore.dev>
References: <312710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312710#issuecomment-2119026110
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nonetrix the easiest way is to just checkout Nixpkgs and this PR. PRs can be checked out with the [Github CLI](https://cli.github.com/), or with Git itself with:
 ```bash
$ git fetch origin refs/pull/312710/head && git checkout FETCH_HEAD
````
You may or may not get binary cache for its dependencies based on the whims of what Hydra happens to have already build on this PR's parent, but you can also checkout a commit that is definitely cached in Hydra, and cherry-pick this PR:

```bash
$ git checkout nixpkgs-unstable && git fetch origin refs/pull/312710/head && git cherry-pick FETCH_HEAD
```

The downside of cherry-picking is that it tests this package definition out of context — i.e., it tests that this package definition is valid in general, but not that it would build once merged into master.

After any of those, the package can be built with the new CLI with `nix build -f . hdos`, with flakes with `nix build '.#hdos'`, or the old CLI with `nix-build -A hdos`.
