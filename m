From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin `stdenvNoCC` pulls in full compiler
Date: Sat, 26 Apr 2025 16:13:52 +0000
Message-ID: <371465.c2832390599@nixpkgs.nixlore.dev>
In-Reply-To: <371465@nixpkgs.nixlore.dev>
References: <371465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371465#issuecomment-2832390599
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More findings: Even though `extraBuildInputs` is empty on `stdenvNoCC`, overriding it to an empty list has an effect on `defaultBuildInputs`:
```
> nix eval --impure --expr '(import <nixpkgs> {}).stdenvNoCC.extraBuildInputs'
[ ]
> nix eval --impure --expr '(import <nixpkgs> {}).stdenvNoCC.defaultBuildInputs'
[ «derivation /nix/store/c9s7bqqlrjhwjbrrh02hj59ird4ww8fi-apple-sdk-11.3.drv» ]
> nix eval --impure --expr '((import <nixpkgs> {}).stdenvNoCC.override { extraBuildInputs = []; }).defaultBuildInputs'
[ ]
```
Could the original fix from #392695 lack some parentheses, like so:
```nix
stdenvNoCC ? (
  stdenv.override (
    {
      cc = null;
      hasCC = false;
    }
    # Darwin doesn’t need an SDK in `stdenvNoCC`.  Dropping it shrinks the closure
    # size down from ~1 GiB to ~83 MiB, which is a considerable reduction.
    // lib.optionalAttrs stdenv.hostPlatform.isDarwin { extraBuildInputs = [ ]; }
  )
),
```
As the code is now, the `//`-operator is evaluated after the `stdenv.override` function call, not within it, right?
