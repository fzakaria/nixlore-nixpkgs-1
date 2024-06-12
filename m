From: "Underknowledge" <Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.2.1 -> 1.2.3
Date: Wed, 12 Jun 2024 14:07:04 +0000
Message-ID: <317121.c2163105397@nixpkgs.nixlore.dev>
In-Reply-To: <317121@nixpkgs.nixlore.dev>
References: <317121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317121#issuecomment-2163105397
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Tryed to install Kanidm on 24.05 but I alway build from source (also failing)
out from Discord from @max-privatevoid 
seems like a build machine choked on it https://hydra.nixos.org/build/262381433#tabs-summary


```log
[1/0/12 built] building kanidm-1.2.3 (checkPhase):    Compiling orca v1.2.3 (/build/source/tools/orca)
[1/0/12 built] building kanidm-1.2.3 (checkPhase): warning: build failed, waiting for other jobs to finish...
[1/0/12 built] building kanidm-1.2.3 (checkPhase): warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/6pwxbjl6makq9y88xjbh5fqisjc413gi-kanidm-1.2.3.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling orca v1.2.3 (/build/source/tools/orca)
       > thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `kanidmd_lib` (lib)
       > warning: build failed, waiting for other jobs to finish...
       > thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `kanidmd_lib` (lib test)
       For full logs, run 'nix log /nix/store/6pwxbjl6makq9y88xjbh5fqisjc413gi-kanidm-1.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/mjnmhcz9b81c2db2ngi5wvr4lp1n8l96-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldxgjb29njsp9csbkdk6zn451i8hzqsx-unit-kanidm.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/db3fqsp0k3vp99f7zadfckk46y4dxiwq-nixos-system-connix-24.05.20240611.47b604b.drv' failed to build
``` 

```
   Compiling kanidmd_lib_macros v1.2.3 (/build/source/server/lib-macros)
   Compiling orca v1.2.3 (/build/source/tools/orca)
thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `kanidmd_lib` (lib)
warning: build failed, waiting for other jobs to finish...
thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `kanidmd_lib` (lib test)
```

To little knowledge to say if this is a rust version thing or a application problem
https://github.com/kanidm/kanidm/tree/v1.2.3/tools/orca
