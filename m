From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxPlugins.extrakto unstable-2021...->unstable-2023-10-21
Date: Sat, 21 Oct 2023 20:50:34 +0000
Message-ID: <262607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262607
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: I don't know how to test these changes. The closest I have gotten is to create the following overlay for my own configuration, which I have confirmed to be working. I will try to learn how to test this further if instructed to do so :warning:
```nix
  nixpkgs.overlays = [
    (self: super: {
      tmuxPlugins =
        super.tmuxPlugins
        // {
          extrakto = super.tmuxPlugins.mkTmuxPlugin {
            pluginName = "extrakto";
            version = "unstable-2023-10-21";
            src = super.fetchFromGitHub {
              owner = "laktak";
              repo = "extrakto";
              rev = "f69af5fb5e5ff6a4ae7e30ec91c7e15146ebdf07";
              sha256 = "sha256-mAe2J81VVrWQKxG3rrAH6oIq47ZFfJtv8OzBiqrr6m8=";
            };
            nativeBuildInputs = [super.pkgs.makeWrapper];
            postInstall = ''
              for f in extrakto.sh open.sh; do
                wrapProgram $target/scripts/$f \
                  --prefix PATH : ${with super.pkgs; lib.makeBinPath [super.pkgs.fzf super.pkgs.python3 super.pkgs.xclip super.pkgs.wl-copy]}
              done
            '';
            meta = {
              homepage = "https://github.com/laktak/extrakto";
              description = "Fuzzy find your text with fzf instead of selecting it by hand";
              license = super.lib.licenses.mit;
              platforms = super.lib.platforms.unix;
              maintainers = with super.lib.maintainers; [kidd];
            };
          };
        };
    })
  ];
```
## Description of changes

The tmux plugin [extrakto](https://github.com/laktak/extrakto) added support for Wayland via `wl-copy`. This commit updates its version in nixpkgs to make use of that.

See PR where Wayland support was added:
https://github.com/laktak/extrakto/pull/87

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262607
base-commit: 8b712819c44aee714ca262faa946d6a7e03b4adb
