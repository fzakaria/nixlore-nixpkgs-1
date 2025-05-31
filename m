From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: facebook/pyrefly
Date: Sat, 31 May 2025 23:06:52 +0000
Message-ID: <412559.c2925916608@nixpkgs.nixlore.dev>
In-Reply-To: <412559@nixpkgs.nixlore.dev>
References: <412559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412559#issuecomment-2925916608
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually approaching it all wrong. This is supposed to be built like a Rust program, not a Python one. I now have a working package: https://github.com/cybardev/nix-channel/blob/42a47ab7/pkgs/pyrefly/package.nix

I will try to make a PR sometime soon (as soon as I make sure I properly understand the contribution guidelines).

---

Edit: actually, now that I think about it, I'm not sure if it's even possible for me to contribute this to nixpkgs, since it uses the [oxalica/rust-overlay](https://github.com/oxalica/rust-overlay) flake. How to approach this? 🤔

Edit2: I followed `eww` (https://github.com/NixOS/nixpkgs/blob/129bbbf4/pkgs/by-name/ew/eww/package.nix#L51) and used `RUSTC_BOOTSTRAP = 1;` which works without the nightly flake. Current `package.nix`: <https://github.com/cybardev/nix-channel/blob/daf25335/pkgs/pyrefly/package.nix>

Edit3: Made the PR https://github.com/NixOS/nixpkgs/pull/412863
