From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/scrutiny: cleanup; point collector at web app port by default
Date: Wed, 06 Mar 2024 13:08:57 +0000
Message-ID: <293413.c1980841165@nixpkgs.nixlore.dev>
In-Reply-To: <293413@nixpkgs.nixlore.dev>
References: <293413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293413#issuecomment-1980841165
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build the tests for this, and got a failure: 

```
nix build -L .#nixosTests.scrutiny
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/gcna7snych2qjfx0mjy5xq5cq1isly3p-source/lib/customisation.nix:268:7:

          267|     in commonAttrs // {
          268|       drvPath = assert condition; drv.drvPath;
             |       ^
          269|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot coerce an integer to a string
 ```
