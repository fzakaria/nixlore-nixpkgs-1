From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytensor: 2.18.2 -> 2.18.4, python311Packages.pymc: 5.10.1 -> 5.10.2
Date: Sat, 16 Dec 2023 15:38:55 +0000
Message-ID: <273654.c1858845994@nixpkgs.nixlore.dev>
In-Reply-To: <273654@nixpkgs.nixlore.dev>
References: <273654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273654#issuecomment-1858845994
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that was an issue from `master` apaprently:
```
❯ nix build -I nixpkgs=flake:github:NixOS/nixpkgs/master -f '<nixpkgs>' --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }' python311Packages.pytensor
error: hash mismatch in fixed-output derivation '/nix/store/mi35kg7f2nfx83g3wqpqzsz1n6f7048f-source.drv':
         specified: sha256-uB5VT4wP08pOkHlxdPJTXK4j5ubmf+hk5oHYPM6diHM=
            got:    sha256-tYryKYpu4AZBHExeLQ3TG62fsHogoNz+srFaXYtrDm8=
```
I'm also getting issues with the cudaPackages' flag selection logic, but they're certainly not related to this PR:
```
❯ nixpkgs-review pr 273654 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }' --skip-package-regex 'python310.*'
...
       … while calling anonymous lambda

         at /home/ss/.cache/nixpkgs-review/pr-273654-2/nixpkgs/pkgs/development/cuda-modules/flags.nix:222:27:

          221|           requestedJetsonDevices =
          222|             lists.filter (cap: cudaComputeCapabilityToIsJetson.${cap})
             |                           ^
          223|               cudaCapabilities;

       error: attribute '"8.6"' missing

       at /home/ss/.cache/nixpkgs-review/pr-273654-2/nixpkgs/pkgs/development/cuda-modules/flags.nix:222:32:

          221|           requestedJetsonDevices =
          222|             lists.filter (cap: cudaComputeCapabilityToIsJetson.${cap})
             |                                ^
          223|               cudaCapabilities;
       Did you mean one of 3.0, 3.2, 3.5, 3.7 or 5.0?
...
```
