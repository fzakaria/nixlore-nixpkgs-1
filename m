From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add `Dns` option to allow users to use `DoT`.
Date: Sun, 08 Dec 2024 16:38:36 +0000
Message-ID: <362613.r2487141321@nixpkgs.nixlore.dev>
In-Reply-To: <362613@nixpkgs.nixlore.dev>
References: <362613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362613#pullrequestreview-2487141321
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it doesn't evaluate
```
% nix-build . --no-out-link --fallback -A nixosTests.systemd-resolved
error:
       … while evaluating the attribute 'drvPath'
         at /home/misuzu/Documents/Other/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: expected a list but found null: null
```
