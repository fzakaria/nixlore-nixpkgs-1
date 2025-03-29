From: "peret" <peret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] parallel-disk-usage: 0.10.0 -> 0.11.0
Date: Sat, 29 Mar 2025 13:59:30 +0000
Message-ID: <393008.c2763379238@nixpkgs.nixlore.dev>
In-Reply-To: <393008@nixpkgs.nixlore.dev>
References: <393008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393008#issuecomment-2763379238
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previous version builds successfully for x86_64-darwin, this one doesn't: (at least on ofborg)

It seems to be related to [this issue](https://github.com/GuillaumeGomez/sysinfo/issues/915), i.e. this update of parallel-disk-usage adds a dependency to the sysinfo crate, which requires a newer Apple SDK. I've seen other packages that solve this problem by explicitly specifying the Apple SDK version in buildInputs, e.g. https://github.com/NixOS/nixpkgs/blob/0c58dc37da3fcc58f880356975611ece97238262/pkgs/by-name/ni/nix-health/package.nix#L31-L39
I think I'll close this PR, then, and open another with the required change.
