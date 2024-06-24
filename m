From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates, python 3.12 as default - 2024-06-19
Date: Mon, 24 Jun 2024 12:39:09 +0000
Message-ID: <320924.c2186484672@nixpkgs.nixlore.dev>
In-Reply-To: <320924@nixpkgs.nixlore.dev>
References: <320924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320924#issuecomment-2186484672
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

737b5cd4f2f0113727312a12b4dfceee877a88c3 broke `nginx` `nixos` module in `staging-next` as `error: nose3-1.3.8 not supported for interpreter python3.12`. Propagated from `gixy`:
```
$ nix build --no-link -f. gixy
error:
       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:365:7:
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

       error: nose3-1.3.8 not supported for interpreter python3.12
```
