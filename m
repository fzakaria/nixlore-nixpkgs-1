From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newsboat requires Rosetta (Intel emulation) on aarch64-darwin
Date: Sun, 25 Feb 2024 02:18:02 +0000
Message-ID: <291013.c1962789584@nixpkgs.nixlore.dev>
In-Reply-To: <291013@nixpkgs.nixlore.dev>
References: <291013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291013#issuecomment-1962789584
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some other issues talking about this.  As you've found out, it seems like the `sh` binary used in the darwin stdenv on aarch64 is wrong.  see this file here:  https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/bootstrap-files/aarch64-apple-darwin.nix

my local test:

```
> curl http://tarballs.nixos.org/stdenv-darwin/aarch64/20acd4c4f14040485f40e55c0a76c186aa8ca4f3/sh --silent --output testsh
> file testsh
testsh: Mach-O 64-bit executable x86_64
```
