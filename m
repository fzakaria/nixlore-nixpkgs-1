From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 18:00:25 +0000
Message-ID: <270475.rc1408169154@nixpkgs.nixlore.dev>
In-Reply-To: <270475.rc1408069790@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.rc1408069790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408169154
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -1677,7 +1710,7 @@ mapAttrs
>        testScript = ''
>          ${nodeName}.start()
>          ${concatStringsSep "\n" (map (line:
> -          if (builtins.substring 0 1 line == " " || builtins.substring 0 1 line == ")")
> +          if (line == "" || builtins.substring 0 1 line == "#"|| builtins.substring 0 1 line == " " || builtins.substring 0 1 line == ")")

When I try that, I get this confusing error:
```
nix-build -A nixosTests.prometheus-exporters.restic
error:
       … while evaluating the attribute 'drvPath'

         at /home/sebastian/Repos/nixpkgs/lib/customisation.nix:260:7:

          259|     in commonAttrs // {
          260|       drvPath = assert condition; drv.drvPath;
             |       ^
          261|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: value is null while a Boolean was expected
```
