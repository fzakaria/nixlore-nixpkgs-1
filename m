From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Wed, 31 Jul 2024 11:45:14 +0000
Message-ID: <331173.r2209934418@nixpkgs.nixlore.dev>
In-Reply-To: <331173@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#pullrequestreview-2209934418
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried this PR and it's failing on `x86_64-linux`:

```
❯ nix build .#python3Packages.grep-ast -L
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/shg5a9h51v2vbiy81hljbf1wmr65rh6k-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at /nix/store/shg5a9h51v2vbiy81hljbf1wmr65rh6k-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: tree-sitter0_21-0.21.3 not supported for interpreter python3.12
~/C/N/nixpkgs > init-grep-ast ✘   
```
