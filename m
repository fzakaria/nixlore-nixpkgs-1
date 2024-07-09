From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: OpenUSD
Date: Tue, 09 Jul 2024 07:41:36 +0000
Message-ID: <325663.c2216839122@nixpkgs.nixlore.dev>
In-Reply-To: <325663@nixpkgs.nixlore.dev>
References: <325663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325663#issuecomment-2216839122
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both plain openusd and blender work for me on master (`nix build .#openusd`, `nix build .#python3Packages.openusd` and `nix build .#blender`).

It's possible that this requires https://github.com/NixOS/nixpkgs/pull/325292 to work properly, which hasn't [propagated](https://nixpk.gs/pr-tracker.html?pr=325292) to nixos-unstable yet?

The python 3.11 version does indeed fail:
```
› nix build .#python311Packages.openusd -L --cores 10
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/idkl6f3jq1ah9xrznr02yqfbcymxkqp0-source/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/idkl6f3jq1ah9xrznr02yqfbcymxkqp0-source/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Python version mismatch in 'python3.11-openusd-24.05':

       The Python derivation 'python3.11-openusd-24.05' depends on a Python derivation
       named 'python3.12-materialx-1.38.10', but the two derivations use different versions
       of Python:

               'python3.11-openusd-24.05' uses /nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9
           'python3.12-materialx-1.38.10' uses /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4

       Possible solutions:

         * If 'python3.12-materialx-1.38.10' is a Python library, change the reference to 'python3.12-materialx-1.38.10'
           in the buildInputs of 'python3.11-openusd-24.05' to use a 'python3.12-materialx-1.38.10' built from the same
           version of Python

         * If 'python3.12-materialx-1.38.10' is used as a tool during the build, move the reference to
           'python3.12-materialx-1.38.10' in 'python3.11-openusd-24.05' from buildInputs to nativeBuildInputs

         * If 'python3.12-materialx-1.38.10' provides executables that are called at run time, pass its
           bin path to makeWrapperArgs:

               makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ materialx ] }" ];

        at /nix/store/idkl6f3jq1ah9xrznr02yqfbcymxkqp0-source/pkgs/development/python-modules/openusd/default.nix:53:3
```

I think I'll leave that to people who understand how python derivations properly work here.
