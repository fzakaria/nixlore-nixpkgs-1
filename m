From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Fri, 16 Feb 2024 12:30:32 +0000
Message-ID: <282286.c1948304783@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1948304783
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I figured it out. All the problems were due to symlinks. For some reason, crystal did not run the `libblake3.a` build at all. When I manually copied the entire shard, the library still did not build, it turned out that all file permissions also applied when copying and crystal simply did not have the rights to write at least something to the `lib/blake3.cr` folder, since all files remained `read-only`. I did a [PR](https://github.com/NixOS/nixpkgs/pull/289266) with changes to `buildCrystalPackage`, so now adding just one `copyShardsDeps` flag solves all problems with both `gi-crystal` and `blake3.cr` since the building environment  in `nix` will now be practically the same as ubuntu's env. Thanks to `GeopJr` for the advice and for the help with the packaging!

I will make changes to the current PR as soon as crystal's PR is merged.
