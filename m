From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 16 Jan 2024 19:39:34 +0000
Message-ID: <281371.rc1453929448@nixpkgs.nixlore.dev>
In-Reply-To: <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1453929448
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix

As per [discussions](https://matrix.to/#/%23stdenv%3Anixos.org/%24Dd9M1g88dCaPBrePzIPmAMZtbtXsA8p2sq4e5zBWlL4?via=someonex.net&via=matrix.org&via=kde.org&via=matrix.mit.edu) I'd consider propagating the coreutils and stuff from `targetStdenv` (we'd have to update `useLibsFrom` each time someone adds native tools as arguments to `wrapCCWith`). In that case, I'd avoid extending the interface (i.e. adding coreutils or making variable names part of the interface; especially that these names are potentially confusing as we just saw)
