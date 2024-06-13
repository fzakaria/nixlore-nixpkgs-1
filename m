From: "dz0ny" <dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.0.5 -> 1.0.6
Date: Thu, 13 Jun 2024 07:43:36 +0000
Message-ID: <319062.c2164868375@nixpkgs.nixlore.dev>
In-Reply-To: <319062@nixpkgs.nixlore.dev>
References: <319062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319062#issuecomment-2164868375
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading or installing and then trying to use devenv breaks with the following error:
```
/nix/store/rjvg7ah5x1im5w0rcmsjp9qbnxsbvv40-nix-2.21-devenv/bin/nix --show-trace --extra-experimental-features nix-command --extra-experimental-features flakes --option warn-dirty false --option eval-cache true --keep-going --max-jobs 5 print-dev-env --profile /Users/dz0ny/pressproxy/.devenv/gc/shell
error:
       … while evaluating the attribute 'config'
         at «github:cachix/devenv-nixpkgs/285676e87ad9f0ca23d8714a6ab61e7e027020c6»/lib/modules.nix:322:9:
          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          323|         _module = checked (config._module);

       … while calling the 'seq' builtin
         at «github:cachix/devenv-nixpkgs/285676e87ad9f0ca23d8714a6ab61e7e027020c6»/lib/modules.nix:322:18:
          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          323|         _module = checked (config._module);

       … while calling the 'throw' builtin
         at «github:cachix/devenv-nixpkgs/285676e87ad9f0ca23d8714a6ab61e7e027020c6»/lib/modules.nix:298:18:
          297|                     ''
          298|             else throw baseMsg
             |                  ^
          299|         else null;

       error:
       error: The option `devenv.isTesting' does not exist. Definition values:
       - In `<unknown-file>': false
```
