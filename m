From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Wed, 28 May 2025 09:13:37 +0000
Message-ID: <329496.c2915573485@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2915573485
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error
```console
$ nix-build -A nixosTests.lemurs
error:
       … while evaluating a branch condition
         at /shed/Projects/nixhome/nixpkgs/master/nixos/tests/all-tests.nix:103:9:
          102|         tree:
          103|         if tree ? recurseForDerivations && tree.recurseForDerivations then
             |         ^
          104|           mapAttrs (k: findTests) (builtins.removeAttrs tree [ "recurseForDerivations" ])

       … in the left operand of the AND (&&) operator
         at /shed/Projects/nixhome/nixpkgs/master/nixos/tests/all-tests.nix:103:41:
          102|         tree:
          103|         if tree ? recurseForDerivations && tree.recurseForDerivations then
             |                                         ^
          104|           mapAttrs (k: findTests) (builtins.removeAttrs tree [ "recurseForDerivations" ])

       … while evaluating the module argument `pkgs' in "/shed/Projects/nixhome/nixpkgs/master/nixos/tests/lemurs.nix":

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /shed/Projects/nixhome/nixpkgs/master/lib/modules.nix:652:66:
          651|       extraArgs = mapAttrs (
          652|         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
             |                                                                  ^
          653|       ) (functionArgs f);
```
same for all of lemurs-* tests
