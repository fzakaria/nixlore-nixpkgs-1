From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.05] kanidm: 1.2.3 -> 1.3.3
Date: Wed, 28 Aug 2024 17:36:08 +0000
Message-ID: <336528.c2315915070@nixpkgs.nixlore.dev>
In-Reply-To: <336528@nixpkgs.nixlore.dev>
References: <336528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336528#issuecomment-2315915070
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this PR broke building kanidm on NixOS 24.05. Updating my system, it now tries to build kanidm from source and fails:

```
       > thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `kanidmd_lib` (lib test)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/pv9c1hnfj78a7lbdbmz7bpyfvxqp61d9-kanidm-1.3.3.drv'
```

Edit: Hydra failed too, but with a timeout: https://hydra.nixos.org/build/270639154
