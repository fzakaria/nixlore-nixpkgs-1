From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss.passthru.tests: unbreak eval
Date: Tue, 30 Jul 2024 20:43:38 +0000
Message-ID: <330687.c2259175424@nixpkgs.nixlore.dev>
In-Reply-To: <330687@nixpkgs.nixlore.dev>
References: <330687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330687#issuecomment-2259175424
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doe sit work for you? Fails the eval for me as:
```
$ nix build github:NixOS/nixpkgs/pull/330687/merge#faiss.tests.pytest
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/1gc9j1qxfq0hs8iz48rfk25brwlv2ly7-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'extra-requires' missing
       at /nix/store/1gc9j1qxfq0hs8iz48rfk25brwlv2ly7-source/pkgs/development/libraries/science/math/faiss/tests.nix:36:3:
           35|   ] ++
           36|   faiss.extra-requires.all;
             |   ^
           37| }
```
