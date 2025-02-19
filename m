From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Wed, 19 Feb 2025 22:41:14 +0000
Message-ID: <275304.c2669924577@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2669924577
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@sternenseemann](https://github.com/sternenseemann) yes, `isev` is only needed for `-fexternal-interpreter`, if you have no intent of using the external interpreter (e.g. only using the internal-interpreter), you can disregard `iserv` outright.

@angerman Hm, but the [`internal-interpreter` flag only has gotten disabled for cross relatively recently](https://gitlab.haskell.org/ghc/ghc/-/commit/f232c872c6adf4472b5a1c88812c57aa2aa76cbe). GHC 9.8, for example, still would have it enabled when cross compiling:

```console
$ /nix/store/dz660y60dym2rvg2d7zvbv2v1r3zpdvz-x86_64-unknown-linux-musl-ghc-native-bignum-9.8.4/bin/x86_64-unknown-linux-musl-ghc --info | grep interpreter
 ,("Use interpreter","YES")
 ,("Have interpreter","YES")
```

This is the same as we'd have with GHC 9.4. `TemplateHaskellQuotes` appears to work (we can build `QuickCheck`), but `TemplateHaskell` proper fails with the error message about the missing target code interpreter.

IIUC, this error message is only generated if `hsc_interp` is `Nothing`, but I can't, for the life of me, figure out how this gets set to `Nothing` after `setTopSessionDynFlags` if `HAVE_INTERNAL_INTERPRETER` is set.
