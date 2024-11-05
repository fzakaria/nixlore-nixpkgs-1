From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Tue, 05 Nov 2024 05:43:44 +0000
Message-ID: <353607.c2456283386@nixpkgs.nixlore.dev>
In-Reply-To: <353607@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#issuecomment-2456283386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just will note here before merging that I noticed a peculiar error on x86_64-darwin:
```
building '/nix/store/8w3w6mgw394sfwpkssg09bihcb19q7hx-sile-test.drv'...
SILE v0.15.5 (Lua 5.2) [Rust]
<STDIN> as xml
! Couldn't find face 'Gentium Plus'
 at     after STDIN: in <snippet>:
                [[<sile>foo</sile>␤]]
Error: runtime error: ...2s77c8blzmqv-sile-0.15.5/share/sile/shapers/harfbuzz.lua:95: 
stack traceback:
        [C]: in ?
        [C]: in function 'error'
        ...7c8blzmqv-sile-0.15.5/share/sile/core/utilities/init.lua:336: in function 'error'
        ...2s77c8blzmqv-sile-0.15.5/share/sile/shapers/harfbuzz.lua:95: in function 'callback'
        ...irh34x42s77c8blzmqv-sile-0.15.5/share/sile/core/font.lua:162: in function 'cache'
        ...2s77c8blzmqv-sile-0.15.5/share/sile/shapers/harfbuzz.lua:40: in function 'shapeToken'
        ...34x42s77c8blzmqv-sile-0.15.5/share/sile/shapers/base.lua:97: in function 'createNnodes'
        ...rh34x42s77c8blzmqv-sile-0.15.5/share/sile/types/node.lua:298: in function 'shape'
        ...2s77c8blzmqv-sile-0.15.5/share/sile/typesetters/base.lua:536: in function 'shapeAllNodes'
        ...77c8blzmqv-sile-0.15.5/share/sile/packages/bidi/init.lua:182: in function 'boxUpNodes'
        ...2s77c8blzmqv-sile-0.15.5/share/sile/typesetters/base.lua:947: in function 'leaveHmode'
        ...34x42s77c8blzmqv-sile-0.15.5/share/sile/classes/base.lua:716: in function 'endPar'
        ...2s77c8blzmqv-sile-0.15.5/share/sile/typesetters/base.lua:352: in function 'endline'
        ...34x42s77c8blzmqv-sile-0.15.5/share/sile/classes/base.lua:737: in function 'finish'
        ...irh34x42s77c8blzmqv-sile-0.15.5/share/sile/core/sile.lua:698: in function <...irh34x42s77c8blzmqv-sile-0.15.5/share/sile/core/sile.lua:697>
```
I know there is an issue with ofborg trying to build such `passthru.tests.test` derivations when it is not even supported on such platforms. On a real `aarch64-darwin` machine, I tried building `sile.passthru.tests.test` and it simply built nothing, so I tested that `<sile>foo</sile>` string on the resulting `sile` file, and it worked OK (besides the default font issue which does not worry me).
