From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode, vscodium: `--help` errors out
Date: Wed, 28 Feb 2024 23:20:52 +0000
Message-ID: <292182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292182
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCode/VSCodium `code --help` and `codium --help` print error messages instead of help message, and exit with status 133.
```console
$ codium --help


#
# Fatal error in , line 0
# Fatal JavaScript invalid size error 169220804 (see crbug.com/1201626)
#
#
#
#FailureMessage Object: 0x7ffc997a60a0
/nix/store/d2wi97gdnpcqa731a7lq87v2s7x8c7k5-vscodium-1.84.2.23317/bin/.codium-wrapped: line 63:  8883 Trace/breakpoint trap   (core dumped) ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" --ms-enable-electron-run-as-node "$@

$ echo "$?"
133
```
```console
$ code --help


#
# Fatal error in , line 0
# Fatal JavaScript invalid size error 169220804 (see crbug.com/1201626)
#
#
#
#FailureMessage Object: 0x7ffc9a7e3770
/nix/store/mhm5ccj9mcqxqh98fm5zfqasb35ppfd5-vscode-1.84.2/bin/.code-wrapped: line 63: 13385 Trace/breakpoint trap   (core dumped) ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" --ms-enable-electron-run-as-node "$@"
$ echo $?
133
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install `vscode`/`vscodium` or run from `nix-shell`.
2. Run `code --help` or `codium --help`.
3. See error.

### Expected behavior
`code --help` and `codium --help` prints their command-line help message, as shown in the following web page:
https://code.visualstudio.com/docs/editor/command-line

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Synthetica9 @bobby285271 @ludovicopiero

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-rc2, NixOS, 23.11 (Tapir), 23.11.20231212.cf28ee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/ch82i0ka6gw80amas17rfy392yyidpsf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292182
