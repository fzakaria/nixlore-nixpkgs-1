From: "ironicbadger" <ironicbadger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Mon, 28 Apr 2025 13:36:26 +0000
Message-ID: <402079.c2835273561@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2835273561
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am seeing the same issue after updating my flake inputs this morning. Firstly, nodejs is not cached anywhere so nix-darwin builds it (which takes a good length of time), and then fails with the following error.

As you can see it has quite a few downstream knock effects.

```
Building nix-darwin config...
nix --extra-experimental-features 'nix-command flakes'  build ".#darwinConfigurations.magrathea.system"
error: builder for '/nix/store/m7gxzgk460q28z52xh211r0gwvz4ak24-nodejs-20.19.0.drv' failed with exit code 2;
       last 25 log lines:
       >   ...
       > ok 3997 known_issues/test-vm-function-declaration-uses-define
       >   ---
       >   duration_ms: 43.59400
       >   ...
       > ok 3998 known_issues/test-vm-ownkeys
       >   ---
       >   duration_ms: 52.70000
       >   ...
       > ok 3999 known_issues/test-vm-ownpropertynames
       >   ---
       >   duration_ms: 43.95600
       >   ...
       > ok 4000 known_issues/test-vm-ownpropertysymbols
       >   ---
       >   duration_ms: 51.31700
       >   ...
       > ok 4001 known_issues/test-vm-timeout-escape-nexttick
       >   ---
       >   duration_ms: 770.20500
       >   ...
       >
       > Failed tests:
       > out/Release/node /private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/parallel/test-module-loading-error.js
       > make: *** [Makefile:557: test-ci-js] Error 1
       For full logs, run 'nix log /nix/store/m7gxzgk460q28z52xh211r0gwvz4ak24-nodejs-20.19.0.drv'.
error: 1 dependencies of derivation '/nix/store/m1bcvly40hbsk4spad66qdhz93jyn0xn-pyright-1.1.382.drv' failed to build
error: 1 dependencies of derivation '/nix/store/scb5fswrx6nywbck2ddcv1jw08wlnb2y-python3.12-inline-snapshot-0.13.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5q0949kw55iyvcab3fx15wl3gc72cns4-python3.12-fastapi-0.115.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l3sf2n9kl8kjq2hffifwrk2va5pg2sam-python3.12-mocket-3.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/06m3wqz851rsfixlvzw7s4ikfnrsir6j-python3.12-geoip2-4.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2iqrygzvl7hcb811r50fwjr115rfm40i-python3.12-ttp-0.9.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c2k4nxzmph2h2z9h0qpspa06q6hcainj-python3.12-ansible-10.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/srzbirxvb1b6x4x25a4pj1shlc49305d-python3.12-ansible-core-2.17.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/754zjzbm5ldjz62dnf354vjsmmmkp1sx-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mzsr3s8020a87dbc5d1wizfz2f7zfr8i-darwin-system-24.11.fc84389.drv' failed to build
error: Recipe `build` failed on line 11 with exit code 1
```

If it is helpful, my nix-config is here https://github.com/ironicbadger/nix-config.
