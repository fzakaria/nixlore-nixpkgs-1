From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: do not skip passing tests
Date: Tue, 20 May 2025 19:34:40 +0000
Message-ID: <348249.c2895635261@nixpkgs.nixlore.dev>
In-Reply-To: <348249@nixpkgs.nixlore.dev>
References: <348249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348249#issuecomment-2895635261
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, nodejs fails to build for me on aarch64-darwin because of tests 🤷‍♂️
```
λ darwin-rebuild switch
building the system configuration...
error: builder for '/nix/store/fkd030sj1jq375fw54y21z2a2m2kj0si-nodejs-20.19.0.drv' failed with exit code 2;
       last 25 log lines:
       > ok 3997 known_issues/test-vm-function-declaration-uses-define
       >   ---
       >   duration_ms: 149.99000
       >   ...
       > ok 3998 known_issues/test-vm-ownkeys
       >   ---
       >   duration_ms: 92.10500
       >   ...
       > ok 3999 known_issues/test-vm-ownpropertynames
       >   ---
       >   duration_ms: 85.89600
       >   ...
       > ok 4000 known_issues/test-vm-ownpropertysymbols
       >   ---
       >   duration_ms: 91.63000
       >   ...
       > ok 4001 known_issues/test-vm-timeout-escape-nexttick
       >   ---
       >   duration_ms: 837.14300
       >   ...
       >
       > Failed tests:
       > out/Release/node /private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/parallel/test-fs-stat-bigint.js
       > out/Release/node /private/tmp/nix-build-nodejs-20.19.0.drv-0/node-v20.19.0/test/parallel/test-module-loading-error.js
       > make: *** [Makefile:557: test-ci-js] Error 1
       For full logs, run 'nix log /nix/store/fkd030sj1jq375fw54y21z2a2m2kj0si-nodejs-20.19.0.drv'.
```
