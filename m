From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] timetagger: 24.07.1 -> 24.12.1
Date: Sat, 14 Dec 2024 10:37:26 +0000
Message-ID: <365152.c2543048623@nixpkgs.nixlore.dev>
In-Reply-To: <365152@nixpkgs.nixlore.dev>
References: <365152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365152#issuecomment-2543048623
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't evaluate
```
% nix-build . --no-out-link --fallback -A pkgs.timetagger
error:
       … while evaluating the attribute 'drvPath'

         at /Users/misuzu/Documents/Nix/nixpkgs/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called without required argument 'rev'

       at /Users/misuzu/Documents/Nix/nixpkgs/pkgs/build-support/fetchgithub/default.nix:4:1:

            3| lib.makeOverridable (
            4| { owner, repo, rev, name ? "source"
             | ^
            5| , fetchSubmodules ? false, leaveDotGit ? null
```
cc @matthiasbeyer
