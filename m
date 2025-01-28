From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Tue, 28 Jan 2025 13:23:51 +0000
Message-ID: <377252.c2618988525@nixpkgs.nixlore.dev>
In-Reply-To: <377252@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#issuecomment-2618988525
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for showing me the cargoDeps. Thats a good solution I think.

Unfortunately, stalwart-mail fails to build:
```
error: builder for '/nix/store/9h444pjqgn8fr1065zsf9hm30bcv3van-stalwart-mail-0.11.3.drv' failed with exit code 1;
       last 25 log lines:
       > test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
       >
       >    Doc-tests tests
       >
       > running 0 tests
       >
       > test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
       >
       >    Doc-tests trc
       >
       > running 0 tests
       >
       > test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
       >
       >    Doc-tests utils
       >
       > running 0 tests
       >
       > test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
       >
       > Finished cargoCheckHook
       > checkPhase completed in 19 minutes 29 seconds
       > Running phase: installPhase
       > Executing cargoInstallHook
       > cp: cannot stat 'resources/config/spamfilter': No such file or directory
       For full logs, run 'nix log /nix/store/9h444pjqgn8fr1065zsf9hm30bcv3van-stalwart-mail-0.11.3.drv'.
error: 1 dependencies of derivation '/nix/store/6q0h4h5yw8pidybnq0fjz4cbg5n7ibls-review-shell.drv' failed to build
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377252`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- stalwart-mail

  :white_check_mark: 1 package built:

- stalwart-cli
