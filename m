From: "toofewtooextra" <toofewtooextra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar
Date: Sat, 12 Apr 2025 18:04:30 +0000
Message-ID: <398186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398186
X-GitHub-Login: toofewtooextra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

waybar wont compile at revision 6a39c6e495eefabc935d8ddf66aa45d85b85fa3f

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this is most likely the reason:

[60/229] Linking static target protocol/libclient_protos.a
FAILED: protocol/libclient_protos.a 
rm -f protocol/libclient_protos.a && ar csrDT protocol/libclient_protos.a protocol/libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o protocol/libclient_protos.a.p/meson-generated_xdg-output-unstable-v1-protocol.c.o protocol/libclient_protos.a.p/meson-generated_idle-inhibit-unstable-v1-protocol.c.o protocol/libclient_protos.a.p/meson-generated_wlr-foreign-toplevel-management-unstable-v1-protocol.c.o protocol/libclient_protos.a.p/meson-generated_ext-workspace-unstable-v1-protocol.c.o protocol/libclient_protos.a.p/meson-generated_river-status-unstable-v1-protocol.c.o protocol/libclient_protos.a.p/meson-generated_river-control-unstable-v1-protocol.c.o protocol/libclient_protos.a.p/meson-generated_dwl-ipc-unstable-v2-protocol.c.o protocol/libclient_protos.a.p/meson-generated_.._dbus-status-notifier-watcher.c.o protocol/libclient_protos.a.p/meson-generated_.._dbus-status-notifier-item.c.o protocol/libclient_protos.a.p/meson-generated_.._dbus-menu.c.o
ar: unrecognized option: s
BusyBox v1.36.1 () multi-call binary.

Usage: ar x|p|t|r [-ov] ARCHIVE [FILE]...

Extract or list FILEs from an ar archive, or create it

        x       Extract
        p       Extract to stdout
        t       List
        r       Create
        -o      Restore mtime
        -v      Verbose
```
### Additional context

_No response_

### System metadata

error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

### Notify maintainers

@FlorianFranzen @lovesegfault @minijackson @rodrgz @Synthetica9 @khaneliman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398186
