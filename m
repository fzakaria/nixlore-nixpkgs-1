From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.capstone: enable, add distutils patch
Date: Tue, 09 Jul 2024 15:35:57 +0000
Message-ID: <325882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325882
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the python bindings for `capstone` on python 3.12 by pulling in a merged but not yet released patch from upstream (https://github.com/capstone-engine/capstone/pull/2271).

Note: `nixpkgs-review` is not happy because multiple dependants rely on `unicorn` which is broken on python 3.12 for similar reasons. (=> https://github.com/NixOS/nixpkgs/pull/325888)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`) <- smoke-tested python312 and python311 module functionality

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325882
base-commit: 3842f57cf40d9fb4998a1431a162a15b77ed545e
