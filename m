From: "raingloom" <raingloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghidra: gdb does not work
Date: Sun, 18 May 2025 23:30:17 +0000
Message-ID: <408548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408548
X-GitHub-Login: raingloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to use Ghidra's debugger frontend does not seem to work.

I first tried wine + gdb, which is understandably trickier to get working, but even the `hello` package doesn't work using simple gdb.

### Steps to reproduce

- Create new Ghidra project
- import a simple executable that is not a script (no shebang line), I used the `hello` command from nixpkgs
- open debugger tool
- click: `debugger/configure and run...` option
- choose gdb
- leave default options
- wait a few seconds for the Ghidra error dialog to show up
- (optional) choose the "keep" option to debug the failed launch

### Expected behaviour

Ghidra should be able to launch gdb on a simple hello worl binary

### Screenshots

_No response_

### Relevant log output
```console
For help, type "help".
Type "apropos word" to search for commands related to "word".
Unable to import 'psutil' - check that it has been installed
Python Exception <class 'ModuleNotFoundError'>: No module named 'google'
Error occurred in Python: No module named 'google'
The target architecture is set to "i386:x86-64".
The target endianness is set automatically (currently little endian).
Reading symbols from /nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello...
(No debugging symbols found in /nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello)
Undefined command: "ghidra".  Try "help".
Undefined command: "ghidra".  Try "help".
Undefined command: "ghidra".  Try "help".
Starting program: /nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello 

Program stopped.
0x00007ffff7fe2780 in _start () from /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2
```
### Additional context

Launching `gdbserver` in a terminal and trying to connect to it results in what seems to be the same error:
```
Unable to import 'psutil' - check that it has been installed
Python Exception <class 'ModuleNotFoundError'>: No module named 'google'
Error occurred in Python: No module named 'google'
The target architecture is set to "auto" (currently "i386").
The target endianness is set automatically (currently little endian).
Connecting to localhost:1234...Remote debugging using localhost:1234
Reading /nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello from remote target...
warning: File transfers from remote targets can be slow. Use "set sysroot" to access files locally instead.
Reading /nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello from remote target...
Reading symbols from target:/nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello...
(No debugging symbols found in target:/nix/store/lz9gfg6iybsh0hiignpk55w99a3bj4vb-hello-2.12.1/bin/hello)
Reading /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2 from remote target...
Reading /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2 from remote target...
Reading symbols from target:/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2...
(No debugging symbols found in target:/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2)
0x00007ffff7fe2780 in _start () from target:/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2
Undefined command: "ghidra".  Try "help".
Undefined command: "ghidra".  Try "help".
Undefined command: "ghidra".  Try "help".
Undefined command: "ghidra".  Try "help".
(gdb) 
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6-zen1, NixOS, 25.05 (Warbler), 25.05pre801034.e06158e58f3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zkgiilfxrjcsznlsgy3lwiz8xwg22ibm-nixos/nixos`

### Notify maintainers

@roblabla @vringar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408548
