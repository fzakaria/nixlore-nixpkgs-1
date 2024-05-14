From: "wrdls" <wrdls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy derivations produce broken python installation for x86_64-linux
Date: Tue, 14 May 2024 07:03:11 +0000
Message-ID: <280855.c2109432839@nixpkgs.nixlore.dev>
In-Reply-To: <280855@nixpkgs.nixlore.dev>
References: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855#issuecomment-2109432839
X-GitHub-Login: wrdls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a similar error as @undefined-moe on mac os.

```
❯ nix-shell -p pypy
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/y4p1bzzriaprvvy6fd9nz3kifjdiblq8-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/y4p1bzzriaprvvy6fd9nz3kifjdiblq8-source/pkgs/stdenv/generic/make-derivation.nix:378:7:

          377|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          378|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          379|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: pycparser-2.22 not supported for interpreter pypy
```

```
❯ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (1.03 MiB download, 8.17 MiB unpacked):
  /nix/store/598vvx2b3lk4p6gh90329mv0fh0a4inm-DarwinTools-1
  /nix/store/x2hwnm42a41wgf8zk53aay78vrklrsxq-bash-interactive-5.2p26
  /nix/store/1ysw4h9l4gclh46sk1jmvsh8jxjnwmk9-nix-info
copying path '/nix/store/x2hwnm42a41wgf8zk53aay78vrklrsxq-bash-interactive-5.2p26' from 'https://cache.nixos.org'...
copying path '/nix/store/598vvx2b3lk4p6gh90329mv0fh0a4inm-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/1ysw4h9l4gclh46sk1jmvsh8jxjnwmk9-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/y4p1bzzriaprvvy6fd9nz3kifjdiblq8-source`
 ```
