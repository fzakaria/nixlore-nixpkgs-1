From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] haskellPackages: update stackage and hackage
Date: Sat, 09 Dec 2023 13:43:58 +0000
Message-ID: <272097.c1848414265@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1848414265
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] [hercules-ci-agent](https://hydra.nixos.org/eval/1802681?filter=hercules-ci-agent) @roberth
>   * [[📱❌]](https://hydra.nixos.org/build/243492880) [[🐧✅]](https://hydra.nixos.org/build/243492912) [haskellPackages](https://hydra.nixos.org/eval/1802681?filter=haskellPackages.hercules-ci-agent)
> - [ ] [[📱❗]](https://hydra.nixos.org/build/243492911) [[🐧✅]](https://hydra.nixos.org/build/243492901) [haskellPackages.hercules-ci-cli](https://hydra.nixos.org/eval/1802681?filter=haskellPackages.hercules-ci-cli) @roberth


The `cachix` library built for `aarch64-linux` looks corrupted.

`/nix/store/f0nv3dh879l7174v565ysdrv6ql84gam-cachix-1.6.1/lib/ghc-9.4.8/aarch64-linux-ghc-9.4.8/libHScachix-1.6.1-IbGJlZgdtPzJybnpGqb5vL-ghc9.4.8.so: undefined symbol: herculeszmcizmcnixzmstorezm0zi3zi4zi0zm70sbs2up85IFj9I0yvdAPO_HerculesziCNixziStoreziInstances_inlinezuczuffizu6989586621679102270_closure`

It is a single output derivation, so the cause can't be a store path mixup combining two builds.
