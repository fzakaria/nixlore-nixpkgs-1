From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Mon, 18 Aug 2025 15:06:42 +0000
Message-ID: <410814.c3197315054@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-3197315054
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Randomly stumbled upon this issue and saw
> todo: find a replacement to list the package in a nicer way

I came up with a couple of alternatives:
- ```sh
  grep -r "gtk2" pkgs -l -Z | sort -z | xargs -0 printf '- [ ] %s\n'
  ```
  `grep`'s `-Z` and `sort`'s `-z` are not in POSIX, though; paths in nixpkgs are nice so it should probably be fine to remove `-Z`, `-z` and `-0` flags.
- ```sh
  nix run nixpkgs#ripgrep -- "gtk2" pkgs -l0 | sort -z | xargs -0 printf '- [ ] %s\n'
  ```
  Note that this depends on the non-POSIX `sort`'s `-z` too; `sort -z` can be removed in favor of using `--sort=path` in ripgrep, but that option makes ripgrep run in single-threaded mode, which is 2x slower on my machine. And, again, `-0` and `-z` could be removed considering nixpkgs paths are nice.

Considering only `*.nix` files are probably needed, this is what I'd use:
```sh
nix run nixpkgs#ripgrep -- "gtk2" pkgs -l -g '*.nix' | sort | xargs printf '- [ ] %s\n'
```

As a completely different option, probably changing something in gtk2 and then running `nixpkgs-review` would help, but that's quite resource heavy.
