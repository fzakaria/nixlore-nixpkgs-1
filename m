From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Fri, 14 Mar 2025 01:46:05 +0000
Message-ID: <383528.c2723117478@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2723117478
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also wonder whether the original behavior of outputting both a executable and .js files is what we want. I'm not sure how to detect the [GHCJS_BROWSER](https://ghc.gitlab.haskell.org/ghc/doc/users_guide/javascript.html#writing-javascript-functions-to-be-nodejs-and-browser-aware) in the derivation, but that looks like it should determine which bits actually are placed in bin ?

I'm tempted to preserve the original behavior at least to start with. If nothing else it should make for smaller migration steps

> So maybe when doInstallIntermediates = false we should instead copy the jsexe dirs ourselves over from dist ?

Am not seeing an alternative really. Seems silly to unconditionally copy over the jsexe from possibly the same derivation output

Example output when intermediates aren't used
```
/nix/store/b0l0r6cbxwc1lpa0l085f15jp1p25w59-hello-1.0.0.2
├── bin
│   ├── hello
│   └── hello.jsexe
│       ├── all.externs.js
│       ├── all.js
│       ├── index.html
│       ├── lib.js
│       ├── out.frefs.js
│       ├── out.frefs.json
│       ├── out.js
│       ├── out.stats
│       ├── rts.js
│       └── runmain.js
└── share
    └── doc
        └── javascript-ghcjs-ghc-9.12.1-inplace
            └── hello-1.0.0.2
                └── LICENSE
```
