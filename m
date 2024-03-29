From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.9.29 -> 0.9.31
Date: Fri, 29 Mar 2024 00:06:27 +0000
Message-ID: <299789.c2026350881@nixpkgs.nixlore.dev>
In-Reply-To: <299789@nixpkgs.nixlore.dev>
References: <299789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299789#issuecomment-2026350881
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, but it seems to me like these few dependencies are very deep inside the dependency tree. `libimagequant` is a dependency of pillow, for example, which is used in over 200 other packages AFAICT.
`libdovi` is a dependency of `libplacebo`, which is in turn a dependency of `ffmpeg`, which is used in over 300 packages.

I can confirm this as well, trying to run `nixpkgs-review` on this PR took forever and then started an enormous fetch of over 30GB:

```
$ nix build --nix-path nixpkgs=/Users/feuh/.cache/nixpkgs-review/pr-299789/nixpkgs nixpkgs-overlays=/tmp/tmp7wydbhe6 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/feuh/.cache/nixpkgs-review/pr-299789/build.nix
[0/15192 built, 12/124/17689 copied (198.3/90017.3 MiB), 117.0/30596.4 MiB DL] fetching IdnaMappingTable.txt from[0/15192 built, 12/124/17689 copied (198.8/90017.3 MiB), 117.3/30596.4 MiB DL] fetching IdnaMappingTable.txt from
$ git worktree remove -f /Users/feuh/.cache/nixpkgs-review/pr-299789/nixpkgs
```

I definitely saw Flask in there at some point as well. So yeah, just something we have to live with, I think.
