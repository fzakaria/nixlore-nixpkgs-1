From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 05 Sep 2024 01:22:58 +0000
Message-ID: <317858.c2330420268@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2330420268
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted as this broke the channel evaluation, see https://github.com/NixOS/nixpkgs/pull/339671#issue-2506577382.

```
$ nix-instantiate nixos/release-small.nix -A nixos.iso_minimal.x86_64-linux
error:
       … while calling the 'deepSeq' builtin
         at /home/hexa/git/nixos/bisect/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the attribute 'outPath'
         at /home/hexa/git/nixos/bisect/lib/customisation.nix:404:13:
          403|           value = commonAttrs // {
          404|             outPath = output.outPath;
             |             ^
          405|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `system.stateVersion' is not of type `NixOS release version, e.g. "24.11"'. Definition values:
       - In `/home/hexa/git/nixos/bisect/nixos/release.nix': "24.11pre56789.gfedcba"
```
