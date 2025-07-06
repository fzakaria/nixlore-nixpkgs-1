From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Sun, 06 Jul 2025 13:46:42 +0000
Message-ID: <383165.c3041633352@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3041633352
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently pkgsStatic / GHC 9.6 fails with:

```
/build/ghc-9.6.7-source
ghc-settings-edit: /nix/store/6c1h38rpdrj0sq993wyaz744wm95dlrc-x86_64-unknown-linux-musl-ghc-native-bignum-9.6.7/lib/x86_64-unknown-linux-musl-ghc-9.6.7/lib/settings: openFile: does not exist (No such file or directory)
error: builder for '/nix/store/rr2n16r4038iw6sdkc884yi0scw8sz7g-x86_64-unknown-linux-musl-ghc-native-bignum-9.6.7.drv' failed with exit code 1;
```

I had already observed this on release-25.05 in some tests, so this seems to be unrelated to the changes in here. Needs to be another fix, I guess.
