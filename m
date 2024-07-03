From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nodePackages.uglify-js: repackage with buildNpmPackage"
Date: Wed, 03 Jul 2024 17:11:06 +0000
Message-ID: <324378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324378
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#323702

Broke eval of various packages using uglify-js.

```
❯ nix-build -A discourse
error:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'discourse-3.2.2'
         whose name attribute is located at /home/hexa/git/nixos/master/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'installPhase' of derivation 'discourse-3.2.2'
         at /home/hexa/git/nixos/master/pkgs/servers/web-apps/discourse/default.nix:384:5:
          383|
          384|     installPhase = ''
             |     ^
          385|       runHook preInstall

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Alias uglify-js is still in node-packages.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324378
base-commit: 4974faa55ee9f7b3e651ba755b644091d89ab22e
