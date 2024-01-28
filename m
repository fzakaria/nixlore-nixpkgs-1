From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wordnet
Date: Sun, 28 Jan 2024 20:19:00 +0000
Message-ID: <284604.c1913710438@nixpkgs.nixlore.dev>
In-Reply-To: <284604@nixpkgs.nixlore.dev>
References: <284604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284604#issuecomment-1913710438
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra agrees that build fails on all of `darwin`:
- https://hydra.nixos.org/job/nixpkgs/trunk/wordnet.aarch64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/wordnet.x86_64-darwin
And works on `linux`:
- https://hydra.nixos.org/job/nixpkgs/trunk/wordnet.aarch64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/wordnet.x86_64-linux

I think it's a `clang-16` update fallout:
```
wn.c:132:1: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
main(int argc,char *argv[])
^
```
Reproducer on `linux`:
```
$ nix build --impure --expr 'with import <nixpkgs> {}; wordnet.override { stdenv = clangStdenv; }' -L
...
wordnet> wn.c:132:1: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
wordnet> main(int argc,char *argv[])
wordnet> ^
wordnet> int
```
Proposed the change as https://github.com/NixOS/nixpkgs/pull/284606
