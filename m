From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 14:51:47 +0000
Message-ID: <338264.c2338342466@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2338342466
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg failed on aarch64-linux https://github.com/NixOS/nixpkgs/pull/338264/checks?check_run_id=29843898664
> 
> ```
> Running phase: installPhase
> error: hash mismatch in fixed-output derivation '/nix/store/3qkg9gsd23m4cxc6hyh0rsbb67k2b26a-bazel_deps.drv':
>          specified: sha256-xW+KZIsOGrDV7WIcg/elHpFEmfs1TfFky3bVqCdWr9k=
>             got:    sha256-aimcCcnkghet0FWikJFL/JtkSGCAAB4MpSlZeIRbemM=
> ```



> and x86_64-linux https://github.com/NixOS/nixpkgs/pull/338264/checks?check_run_id=29843977119
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/74jfak0rz8f12ykbvm8fbq8bl8sipgqk-bazel_deps.drv':
>          specified: sha256-xW+KZIsOGrDV7WIcg/elHpFEmfs1TfFky3bVqCdWr9k=
>             got:    sha256-P3AvZq3cUon0KtJhOY0iiLJItLNUyAfcufeJo+YZQ48=
> ```
> 
> notably with a different value, so output is either platform-dependent and/or time-dependent

I will see if the hash has changed for x86_64-linux. If it has not, it's likely that this is platform-dependent. If that is the case, there are a couple things we can do here:
- per-platform deps FOD
- single deps FOD that runs `bazel vendor` with a `--platform` argument for all supported platforms.

The second option is going to be slower, but it will result in a single FOD that will likely be much smaller than the resulting per-platform FODs would be added together.
