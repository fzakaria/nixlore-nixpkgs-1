From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] modules/virtualisation: add shared options, merge various diskSize options
Date: Tue, 10 Sep 2024 00:57:04 +0000
Message-ID: <339535.c2339405707@nixpkgs.nixlore.dev>
In-Reply-To: <339535@nixpkgs.nixlore.dev>
References: <339535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339535#issuecomment-2339405707
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke all nixos tests and has as such become a channel blocker.

```
❯ nom-build -A nixosTests.installer
error:
       … while evaluating the attribute 'drvPath'
         at /home/hexa/git/nixos/staging/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - Setting virtualisation.diskSize to `auto` is not supported by the current image build or vm runner; use an explicit size.
