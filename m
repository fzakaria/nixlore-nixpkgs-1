From: "nepeat" <nepeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perl on macOS in non-default store + Gatekeeper enabled
Date: Wed, 06 Mar 2024 07:22:33 +0000
Message-ID: <293685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293685
X-GitHub-Login: nepeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I am attempting to build Nix on a macOS 14.3.1 (23D60) machine with Gatekeeper settings configured to "App Store and identified developers". The Nix store and state directories are placed in my home folder due to restrictions preventing me from using /nix as the Nix folder.

When Nix attempts to build `perl`, it fails due to a Gatekeeper code signature kill for `miniperl`.

Forgive me for having such a non-standard setup but I believe I am certainly the first to cut a ticket for this oddity.

Steps to reproduce the behavior:
1. Have a bootstrap version of Nix built using home folder as a store + state directory.
```
# configure command pasted for reference
PKG_CONFIG_PATH="$HOME/opt/brew/opt/libarchive/lib/pkgconfig:$HOME/nix-bootstrap/lib/pkgconfig" \
    bash ./configure --prefix="$HOME/nix-bootstrap" \
    --with-store-dir="$HOME/nix/store" \
    --localstatedir="$HOME/nix/var" \
    --disable-unit-tests \
    --disable-functional-tests \
    --disable-gc \
    --disable-doc-gen
```
2.  Use nixpkgs unstable and configure a basic nixpkgs config for Nix
3. `nix-env -iA nix -f ~/.nix-defexpr/channels/nixpkgs -v`

### Build log

https://gist.github.com/nepeat/2b76608a6657fb85e455aaf31c9a7f66

### Additional context

#### .nixpkgs/config.nix
```
pkgs:
 {
   packageOverrides = self: {
     nix = self.nix.override {
       # Replace $HOME with your actual home directory; it will not
       # be expanded for you.
       storeDir = "/Users/nepeat/nix/store";
       stateDir = "/Users/nepeat/nix/var";
     };
   };
 }
```
#### Gatekeeper kill
```
Incident Identifier: XXXXXXXX
CrashReporter Key:   XXXXXXXX
Hardware Model:      Mac14,10
Process:             miniperl [16797]
Path:                /private/tmp/*/miniperl
Identifier:          miniperl
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Unspecified
Parent Process:      Exited process [15354]
Coalition:           com.googlecode.iterm2 [1127]
Responsible Process: iTerm2 [2920]

Date/Time:           2024-03-05 23:09:54.0703 -0800
Launch Time:         2024-03-05 23:09:53.9907 -0800
OS Version:          macOS 14.3.1 (23D60)
Release Type:        User
Report Version:      104

Exception Type:  EXC_CRASH (SIGKILL (Code Signature Invalid))
Exception Codes: 0x0000000000000000, 0x0000000000000000
Termination Reason: CODESIGNING 1 Taskgated Invalid Signature

```
### Notify maintainers

CC @eelco

### Metadata

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Unable to run this due to an incomplete Nix setup. It attempts to build perl.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293685
