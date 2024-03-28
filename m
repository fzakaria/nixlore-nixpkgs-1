From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-09-14 -> unstable-2023-12-31
Date: Thu, 28 Mar 2024 09:13:33 +0000
Message-ID: <273694.c2024729476@nixpkgs.nixlore.dev>
In-Reply-To: <273694@nixpkgs.nixlore.dev>
References: <273694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273694#issuecomment-2024729476
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since switched to using home manager as a NixOS Module, so I can't comment on whether it would be an issue. I generally think, though that a versioned branch of `nixpkgs` should have a version of Home Manager in it that is made for that `nixpkgs` branch. I.e. in `nixos-23.11` or `nixpkgs-23.11-darwin` the version of the `home-manager` package in there should be `23.11`. Backporting newer versions of Home Manager is likely not something that should be done without extensive testing.

EDIT: This backport didn't upgrade the version of `home-manager` in `nixos-23.11` to `24.05`, I just ran this command:
```
❯ nix --experimental-features 'nix-command flakes' run nixpkgs/nixos-23.11#home-manager -- --version
23.11-pre
```
I think it's possible that there's something a little weird going on with your `NIX_PATH`, because it looks like your `nix-shell` is using `nixpkgs-unstable`:
```
❯ nix --experimental-features 'nix-command flakes' run nixpkgs/nixpkgs-unstable#home-manager -- --version
24.05-pre
```
