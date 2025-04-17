From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: puredata: fails to launch on aarch64-linux - segmentation fault in TCL/TK code
Date: Thu, 17 Apr 2025 18:02:55 +0000
Message-ID: <399533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399533
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Puredata's `pd` CLI fails to launch the GUI, crashing with a segfault seemingly within the TCL/TK code.

### Steps to reproduce

1. Be on `aarch64-linux`
2. `$ nix shell nixpkgs#puredata`
3. `$ pd`

### Expected behaviour

Does not segfault.

### Screenshots

_No response_

### Relevant log output
```console
$ pd -d 3
>> pdtk_watchdog
>> ::dialog_path::set_paths {} {} {{/home/mindtree/.local/lib/pd/extra/} {/home/mindtree/pd-externals} {/usr/local/lib/pd-externals} {/nix/store/d1b06abl9y45pq480rzck96ills7ybmb-puredata-0.54-1/lib/pd/extra} } ;
>> ::dialog_startup::set_libraries {} ;
>> set_escaped ::sys_verbose 0
>> set_escaped ::sys_use_stdpath 1
>> set_escaped ::sys_defeatrt 0
>> set_escaped ::sys_zoom_open 0
>> ::dialog_startup::set_flags {} ;
>> pdtk_pd_startup 0 54 1 {} { {OSS 2} {ALSA 1} {portaudio 4} {jack 5} } { {OSS-MIDI 0} {ALSA-MIDI 1} } {DejaVu Sans Mono} bold
Segmentation fault (core dumped)
```
### Additional context

Here is the strace output:
```
$ strace -f -o pd_trace.txt pd -d 3
```
[pd_trace.txt](https://github.com/user-attachments/files/19798680/pd_trace.txt)

The issue appears to be this line:
```
271948 uname( <unfinished ...>
...
271948 --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xffffffff86db2940} ---
```
This appears to be a memory addressing issue when trying to call the uname function. The problem appears to be related to the Tcl/Tk GUI initialization?

Perhaps our configuration for these isn't quite setup correctly for `aarch64-linux` or something along these lines?

Just to confirm the issue is TCL/TK-GUI related, `pd` does seem to work with `-nogui`.

### System metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.13.5-asahi, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`
```
### Notify maintainers

cc @carlthome (puredata maintainer)

I'd tag TCL/TK maintainers, alas none are listed.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399533
