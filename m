From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Fri, 26 Jan 2024 14:15:49 +0000
Message-ID: <282286.c1912137031@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1912137031
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent so much time building, but nothing worked. `blake3-cr` cannot run on `nix` as a `shard` due to the read-only filesystem, so `blake3c` will not compile due to a write permission error. I placed this package as a regular dependency without a symlink, but for some reason Crystal on Nix can't build the original C library, I spent two days trying to figure out why, but to no avail. So I still build `blake3-cr` in another derivation, I don't see any other way out
