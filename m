From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2022.3.0 -> 2023.3.0
Date: Tue, 02 Apr 2024 12:54:39 +0000
Message-ID: <267171.c2031968818@nixpkgs.nixlore.dev>
In-Reply-To: <267171@nixpkgs.nixlore.dev>
References: <267171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267171#issuecomment-2031968818
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!

When trying to build this, i get;
```
$ nix-build --no-out-link -E 'let pkgs = import <nixpkgs> { }; in pkgs.callPackage ./default.nix {}'
error:
       … while calling the 'abort' builtin

         at /nix/store/dvyvrx4d4q99w38lsr6disbzhzr7gc09-nixos/nixos/lib/customisation.nix:269:13:

          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "mkDerivation" at /home/sperber/Downloads/default.nix:2'
```
When i add it to `environment.systemPackages` i get;
```
error:
       … while calling the 'head' builtin

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1541:11:

         1540|         || pred here (elemAt values 1) (head values) then
         1541|           head values
             |           ^
         1542|         else

       … while evaluating the attribute 'value'

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "mkDerivation" at /home/sperber/Dokumente/Install/Linux/Nixos/etc_nixos/opentrack/default.nix:2'
```
Does it (still) build for you?
