From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: some apps crash when connected screen is turned off and back on
Date: Thu, 29 May 2025 12:51:17 +0000
Message-ID: <412073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412073
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I turn off the last connected screen, some apps[0] crash with a segfault.
What I checked so far:
* number of initially connected/configured screens doesn't seem to matter
* screen locking doesn't seem to matter

[0]:
Always crash:
* konsole, kate

Sometimes crash:
* firefox, floorp, thunderbird

Haven't crashed (yet?):
* native cosmic apps (terminal, settings), signal-desktop

### Steps to reproduce

the easiest way to reproduce it for me is with two screens initially turned on, and with konsole as it reliably crashes and - when running - stays attached to the terminal (doesn't fork into background)
1. run konsole from cosmic terminal to have a clear indication that the process is still running
2. move konsole window to the screen that will be turned off, or turn off the screen it appeared on (doesn't matter)
3. turn off the screen.
4. the process should still be running at this point
5. turn the screen back on, at which point the process will exit and you'll get a crash notification and a segfault message if it was started in the terminal.

Moving the window to a screen that's already turned off also reproduces the crash.

### Expected behaviour

Not crashing

### Screenshots

_No response_

### Relevant log output

```console
❯ konsole
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
QLayout: Cannot add a null widget to QHBoxLayout/
KCrash: Application '.konsole-wrapped' crashing... crashRecursionCounter = 2
[1]    112319 segmentation fault (core dumped)  konsole
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250528.dfea573`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(ar): `"nixos"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ifkpry1fi04hs6cb2h3dsz96yhniv2gp-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412073
