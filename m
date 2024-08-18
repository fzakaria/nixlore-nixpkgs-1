From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: 0.17.0 -> 0.17.0-unstable-2024-08-12
Date: Sun, 18 Aug 2024 20:32:15 +0000
Message-ID: <334814.c2295381866@nixpkgs.nixlore.dev>
In-Reply-To: <334814@nixpkgs.nixlore.dev>
References: <334814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334814#issuecomment-2295381866
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how do you know [8a33541](https://github.com/NixOS/nixpkgs/commit/8a3354191c0d7144db9756a74755672387b702ba) relates to this issue update?

This patch is merged to the nixpkgs/master branch.

you said you run nixos-unstable.  trunk-combined is the hydra jobset that builds it.  8a33541 is the last commit where nixpkgs/master was when the eval began to build nixos-unstable. so it is not an 'issue' just a reference to where nixpkgs was.  hydra is building [`nixos-24.11pre668759.8a3354191c0d`](https://hydra.nixos.org/build/269973213#tabs-details)

if eval succeeds (with the [trunk-combined:tested ](https://hydra.nixos.org/job/nixos/trunk-combined/tested) job) it will copy the binaries to cache.nixos.org, merge nixpkgs/8a3354191c0d to nixpkgs/nixos-unstable, and update the channel.  then you will be able to pull the binary.  (but delta will be [0.18.0](https://hydra.nixos.org/build/269980675) because this patch was superseded)

https://wiki.nixos.org/wiki/Channel_branches

(at least this is my understanding)
