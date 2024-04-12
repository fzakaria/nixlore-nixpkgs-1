From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Fri, 12 Apr 2024 12:22:25 +0000
Message-ID: <294933.c2051657655@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2051657655
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`

- on `aarch64-darwin`
```sh
# ...
Auto-merging pkgs/development/r-modules/default.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/philipp/.cache/nixpkgs-review/rev-470a49066c264cd50f197b9817b7101817905205/nixpkgs nixpkgs-overlays=/tmp/tmpcqncjo00 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
Nothing to be built.
$ /nix/store/97wfvkpc87y75ngqka565wp3djjm072f-nix-2.18.1/bin/nix-shell /Users/philipp/.cache/nixpkgs-review/rev-470a49066c264cd50f197b9817b7101817905205/shell.nix --nix-path nixpkgs=/Users/philipp/.cache/nixpkgs-review/rev-470a49066c264cd50f197b9817b7101817905205/nixpkgs nixpkgs-overlays=/tmp/tmpcqncjo00
```
- on `x86_64-linux`
```sh
$ git merge --no-commit --no-ff 470a49066c264cd50f197b9817b7101817905205
Auto-merging pkgs/development/r-modules/default.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/spectral-cockpit/.cache/nixpkgs-review/rev-470a49066c264cd50f197b9817b7101817905205/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
Nothing to be built.
```
