From: "Jatsekku" <Jatsekku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Tue, 30 Jul 2024 22:24:04 +0000
Message-ID: <325220.c2259307539@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2259307539
X-GitHub-Login: Jatsekku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked it again recently, and this time it seems that wx-python is causing the problem:
```console
[user@system:~]$ nix shell nixpkgs#kikit
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: wxpython-4.2.1 not supported for interpreter python3.12
```
