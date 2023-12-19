From: "ekg" <ekg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: semgrep-1.37.0
Date: Tue, 19 Dec 2023 22:51:43 +0000
Message-ID: <275525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275525
X-GitHub-Login: ekg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On android on an ARM device install nix-on-droid from fdroid. https://f-droid.org/en/packages/com.termux.nix/
2. Attempt to install semgrep: `nix profile install nixpkgs#semgrep`

### Build log
```
localhost% nix profile install nixpkgs#semgrep                                                   [14/85]
error: Package ‘semgrep-1.37.0’ in /nix/store/rljhbqllgqdyc4f22iwyf857fjg5wfnx-source/pkgs/tools/securit
y/semgrep/default.nix:116 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-unknown-linux-gnu"
         package.meta.platforms = [
           "aarch64-darwin"
           "x86_64-darwin"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment
 variable   for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
### Additional context

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
localhost% nix-shell -p nix-info --run "nix-info -m"                                            warning: Nix search path entry '/data/data/com.termux.nix/files/home/.nix-defexpr/channels/nixpkgs/' does not exist, ignoring                   error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
                                                       at «string»:1:25:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""                   |                         ^
(use '--show-trace' to show detailed location information)
```
Seems broken on my system. Nix works in general though.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275525
