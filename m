From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 15:04:12 +0000
Message-ID: <353142.c2453017320@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#issuecomment-2453017320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also look at the following:

```
pkgs/build-support/bintools-wrapper/add-hardening.sh:for flag in ${NIX_HARDENING_ENABLE_@suffixSalt@-}; do

pkgs/build-support/bintools-wrapper/add-flags.sh:    NIX_HARDENING_ENABLE

pkgs/build-support/cc-wrapper/fortran-hook.sh:: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}
pkgs/build-support/cc-wrapper/setup-hook.sh:: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}
pkgs/build-support/bintools-wrapper/setup-hook.sh:: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}

pkgs/applications/networking/cluster/linkerd/generic.nix:    if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
pkgs/build-support/go/module.nix:      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
pkgs/build-support/go/package.nix:      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then

pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix:          "-ENIX_HARDENING_ENABLE"
pkgs/development/compilers/swift/foundation/default.nix:    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/fortify/}
pkgs/development/libraries/libffi/3.3.nix:    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/fortify/}
pkgs/development/libraries/libffi/default.nix:    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/fortify3/}
pkgs/development/libraries/libffi/default.nix:    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/fortify/}
pkgs/development/tools/misc/ltrace/default.nix:    NIX_HARDENING_ENABLE="" \
pkgs/stdenv/generic/make-derivation.nix:      NIX_HARDENING_ENABLE = enabledHardeningOptions;
```

(stripped the grep output for trivial stuff)
