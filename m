From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation: improve preSwitchChecks
Date: Fri, 24 Jan 2025 22:55:25 +0000
Message-ID: <375961.c2613551126@nixpkgs.nixlore.dev>
In-Reply-To: <375961@nixpkgs.nixlore.dev>
References: <375961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375961#issuecomment-2613551126
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More hermetic reproducer (with patch above):
```
$ nix build -f. nixosTests.switchTest

evaluation warning: The Perl implementation of switch-to-configuration will be deprecated
                    and removed in the 25.05 release of NixOS. Please migrate to the
                    newer implementation by removing `system.switch.enableNg = false`
                    from your configuration. If you are unable to migrate due to any
                    issues with the new implementation, please create an issue and tag
                    the maintainers of `switch-to-configuration-ng`.
error:
       … while evaluating the attribute 'drvPath'
         at /tmp/nixpkgs/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating the option `nodes.machine.system.build.toplevel':

       … while evaluating definitions from `/tmp/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.machine.system.systemBuilderArgs':

       … while evaluating definitions from `/tmp/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.machine.system.preSwitchChecksScript':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `nodes.machine.system.preSwitchChecksScript' is not of type `path in the Nix store'. Definition values:
       - In `/tmp/nixpkgs/nixos/modules/system/activation/pre-switch-check.nix': "/0zp3kfip3vypj8im8wr8w3yay8vid9gsghhnahc539gjj7y7js3s/bin/pre-switch-checks"
```
