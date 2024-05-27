From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repart-image: remove --map-root-user flag from unshare
Date: Mon, 27 May 2024 15:26:34 +0000
Message-ID: <314890.c2133695952@nixpkgs.nixlore.dev>
In-Reply-To: <314890@nixpkgs.nixlore.dev>
References: <314890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314890#issuecomment-2133695952
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur: seems like `appliance-repart-image` test is broken on master right now:

```
$ nix repl
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :l .
Added 21505 variables.

nix-repl> :b nixosTests.appliance-repart-image
error:
       … while evaluating the attribute 'drvPath'

         at /home/danielbarter/nixpkgs/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `nodes.machine.system.image.version' is not of type `null or string matching the pattern ^[a-z0-9._-~^]+$'. Definition values:
       - In `/home/danielbarter/nixpkgs/nixos/tests/appliance-repart-image.nix': "1-rc1"
```
Will see if I can fix
