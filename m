From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Sat, 03 May 2025 15:39:27 +0000
Message-ID: <399767.c2848679425@nixpkgs.nixlore.dev>
In-Reply-To: <399767@nixpkgs.nixlore.dev>
References: <399767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399767#issuecomment-2848679425
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
❯ nix run nixpkgs#nix-prefetch-git -- https://github.com/freebsd/atf --rev atf-0.22 2>/dev/null | grep hash
  "hash": "sha256-Uvi2/iZM1AfmBX+05fzNUlfSBSrGw0c3SE1qKyLa2Zo=",
```

I also get the `Uvi2/...La2Zo=` hash when fetching from git.

However, running `nix build nixpkgs#atf --rebuild` on NixOS seems to work, probably because my machine has the atf source already downloaded from earlier attempts. 🤔

When I run in a completely fresh store, e.g.
`sudo unshare -n nix build nixpkgs#atf --rebuild --refresh -L --store /tmp/nixstore`, i get `error: some outputs of '/nix/store/l9pgdpv766jz2hcldvhzgwspch9iw120-atf-0.22.drv' are not valid, so checking is not possible`

but doing the same with internet access works.. ` nix build nixpkgs#atf --rebuild --refresh -L --store /tmp/nixstore`
