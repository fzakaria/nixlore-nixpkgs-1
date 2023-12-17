From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sun, 17 Dec 2023 22:45:29 +0000
Message-ID: <274565.c1859310077@nixpkgs.nixlore.dev>
In-Reply-To: <274565@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#issuecomment-1859310077
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you clarify exactly what this PR is meant to enable? i tried `nix build '.#pkgsCross.aarch64-multiplatform.hare'`, and it still fails:
```
Error: unknown configure option --build=x86_64-unknown-linux-gnu
```

same with `harec`.

cross-compilation of hare packages from x86_64 (like bonsai, over [here](https://github.com/NixOS/nixpkgs/pull/233892)) already works without this, and the patch doesn't do anything to simplify that (you were right that `HARE_TARGET_FLAGS` was specific to the bonsai package), nor to enable other packages like `treecat`.

is it specifically enabling cross compilation from non-x86_64 hosts?
