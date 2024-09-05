From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/version: validate system.stateVersion"
Date: Thu, 05 Sep 2024 01:21:37 +0000
Message-ID: <339671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339671
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#317858

```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.iso_minimal.x86_64-linux: error:
       … while calling the 'deepSeq' builtin

         at /nix/store/q6clqkg4j8bij5ff0q8hdwnc0cmbacbv-source/lib/customisation.nix:415:7:

          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the attribute 'outPath'

         at /nix/store/q6clqkg4j8bij5ff0q8hdwnc0cmbacbv-source/lib/customisation.nix:404:13:

          403|           value = commonAttrs // {
          404|             outPath = output.outPath;
             |             ^
          405|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `system.stateVersion' is not of type `NixOS release version, e.g. "24.11"'. Definition values:
       - In `/nix/store/q6clqkg4j8bij5ff0q8hdwnc0cmbacbv-source/nixos/release.nix': "24.11pre676716.6f16e67b4921"
nixos.iso_minimal.aarch64-linux: error:
       … while calling the 'deepSeq' builtin

         at /nix/store/q6clqkg4j8bij5ff0q8hdwnc0cmbacbv-source/lib/customisation.nix:415:7:

          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the attribute 'outPath'

         at /nix/store/q6clqkg4j8bij5ff0q8hdwnc0cmbacbv-source/lib/customisation.nix:404:13:

          403|           value = commonAttrs // {
          404|             outPath = output.outPath;
             |             ^
          405|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `system.stateVersion' is not of type `NixOS release version, e.g. "24.11"'. Definition values:
       - In `/nix/store/q6clqkg4j8bij5ff0q8hdwnc0cmbacbv-source/nixos/release.nix': "24.11pre676716.6f16e67b4921"
 at /nix/store/v4m018s4j4ijqj9bmy4vp39pbj27aacz-hydra-perl-deps/lib/perl5/site_perl/5.38.2/Catalyst/Model/DBIC/Schema.pm line 526
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/339671
base-commit: f961d282619dc6194892785a195d57a57acc83aa
