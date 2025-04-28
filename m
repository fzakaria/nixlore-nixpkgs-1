From: "wra-bradshaw" <wra-bradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitmproxy: Python log handler active causing log redundancy and spam rendering the TUI unusable
Date: Mon, 28 Apr 2025 02:53:38 +0000
Message-ID: <402421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402421
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running `mitmproxy`, `mitmdump`, and `mitmweb`, the terminal is filled with the usual output of these commands, as well as a spew of duplicate logs from what appears to be the default python log handler.

### Steps to reproduce

1. Use aarch64-darwin
2. `nix shell github:NixOS/nixpkgs/nixpkgs-unstable#mitmproxy`
3. `mitmproxy`
4. Try clicking, dragging, pressing keys to generate output from the logger & fill your screen.

### Expected behaviour

The `mitmproxy` TUI should be displayed as is shown in the documentation (https://docs.mitmproxy.org/stable/mitmproxytutorial-userinterface/)

### Screenshots

https://asciinema.org/a/bRS8769ACr3ObudHzlARUTnN0

### Relevant log output

This is a sample of the logs output from `mitmtui` (no arguments) that overlay the TUI:
```console
INFO:mitmproxy.proxy.mode_servers:HTTP(S) proxy listening at *:8080.
DEBUG:urwid.event_loop.main_loop.MainLoop:Setting alarm in 0.5 seconds with callback <function ConsoleMaster.sig_call_in.<locals>.cb at 0x105379f80>
DEBUG:urwid.event_loop.main_loop.MainLoop:Starting event loop 'AsyncioEventLoop' to manage display.
DEBUG:urwid.event_loop.main_loop.MainLoop:Screen size recalculated: (104, 62)
```
This is a sample output of `mitmweb --mode local`. Logs starting with 'DEBUG' and 'INFO' appear to be from the python default log handler, whereas the timestamped ones appear to be using [TermLogHandler](https://github.com/mitmproxy/mitmproxy/blob/main/mitmproxy/addons/termlog.py).
```console
DEBUG:mitmproxy.proxy.server:transports closed!
DEBUG:mitmproxy.proxy.server:transports closed!
DEBUG:mitmproxy.proxy.server:transports closed!
DEBUG:mitmproxy.proxy.server:transports closed!
INFO:mitmproxy.proxy.server:server disconnect 8.8.8.8:443
[12:23:59.462][127.0.0.1:0] server disconnect 8.8.8.8:443
INFO:mitmproxy.proxy.server:server disconnect 8.8.8.8:443
[12:23:59.463][127.0.0.1:0] server disconnect 8.8.8.8:443
DEBUG:mitmproxy.proxy.server:transports closed!
INFO:mitmproxy.proxy.server:server disconnect 8.8.8.8:443
[12:23:59.463][127.0.0.1:0] server disconnect 8.8.8.8:443
INFO:mitmproxy.proxy.server:server disconnect 8.8.8.8:443
[12:23:59.463][127.0.0.1:0] server disconnect 8.8.8.8:443
INFO:mitmproxy.proxy.server:server disconnect 8.8.8.8:443
[12:23:59.464][127.0.0.1:0] server disconnect 8.8.8.8:443
DEBUG:mitmproxy.proxy.server:transports closed!
INFO:mitmproxy.proxy.server:client disconnect
[12:23:59.466][127.0.0.1:0] client disconnect
DEBUG:mitmproxy.proxy.server:closing transports...
INFO:mitmproxy.proxy.server:client disconnect
[12:23:59.467][127.0.0.1:0] client disconnect
```
### Additional context

I have tested `mitmproxy` from source by following the [instructions in the repository](https://github.com/mitmproxy/mitmproxy/blob/main/CONTRIBUTING.md) and did not encounter this issue, hence why I am reporting here.

I have quite limited python knowledge (and especially buildPythonModule knowledge), so I'm hoping that my initial investigation is helpful to someone.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402421
