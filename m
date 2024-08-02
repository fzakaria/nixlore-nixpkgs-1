From: "ClockGen" <ClockGen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor browser crashes when using bridges
Date: Fri, 02 Aug 2024 20:47:52 +0000
Message-ID: <331851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331851
X-GitHub-Login: ClockGen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After a recent nixos-unstable update tor-browser no longer works with bridges enabled.
Even with a clean profile (I deleted `~/.tor browser`) it still happens.

When running tor browser with any mode that uses bridges, it immediately crashes upon connecting with this message:

![screenshot](https://github.com/user-attachments/assets/10cd38df-b0e3-4834-8ae4-e33005291d1b)

Tor log contains the following lines:
```
[NOTICE] DisableNetwork is set. Tor will not make or accept non-control network connections. Shutting down all existing connections.
[NOTICE] Opening Socks listener on /run/user/1000/Tor-12/socks.socket
[NOTICE] Opened Socks listener connection (ready) on /run/user/1000/Tor-12/socks.socket
[WARN] Managed proxy "/nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird" process terminated with status code 139
[ERR] tor_assertion_failed_(): Bug: src/feature/client/transports.c:519: proxy_prepare_for_restart: Assertion mp->conf_state == PT_PROTO_COMPLETED failed; aborting. (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug: Tor 0.4.8.12 (git-2beaa7557c3c93ec): Assertion mp->conf_state == PT_PROTO_COMPLETED failed in proxy_prepare_for_restart at src/feature/client/transports.c:519: . Stack trace: (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(log_backtrace_impl+0x57) [0x55eb138e5dc7] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(tor_assertion_failed_+0x148) [0x55eb138f0de8] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(+0xc37d2) [0x55eb138c37d2] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(+0xc5117) [0x55eb138c5117] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(process_notify_event_exit+0x4b) [0x55eb138faa8b] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(notify_pending_waitpid_callbacks+0xe9) [0x55eb138fc419] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/libevent-2.1.so.7(+0x1fcda) [0x7f103301fcda] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/libevent-2.1.so.7(event_base_loop+0x4d7) [0x7f10330204f7] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(do_main_loop+0xdd) [0x55eb1386c6ed] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(tor_run_main+0x1d5) [0x55eb13867fe5] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(tor_main+0x49) [0x55eb138643f9] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(main+0x19) [0x55eb13863fd9] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6(+0x2a14e) [0x7f103341814e] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7f1033418209] (on Tor 0.4.8.12 2beaa7557c3c93ec)
[ERR] Bug:     /nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/tor(_start+0x2a) [0x55eb1386402a] (on Tor 0.4.8.12 2beaa7557c3c93ec)
```
Standalone version of tor-browser works fine. Older built version from unstable channel (approximately a week ago) also works fine.

Investigating further, I see that pluggable transport executable, packaged with tor-browser, crashes. I tried running it manually (by just executing `/nix/store/v14f72p99w227ysvx14b1wrkdcc53fxp-tor-browser-13.5.1/share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird` without any arguments), which instantly crashes on launch:

`fish: Job 1, './lyrebird' terminated by signal SIGSEGV (Address boundary error)`

That also happens to the other two PTs available.

Note that this happens even in a clean nixos installation in a VM.

To make sure, I tested tor-browser from my older, working nixos build:

`[ERROR]: lyrebird - must be run as a managed transport`

The executable didn't crash and launched correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch tor-browser
2. Enable bridges by either using "select a built-in bridge" or "Add new bridges"
3. Try to connect

### Expected behavior
Tor-browser working with bridges.

### Notify maintainers

@felschr
@panicgh
@joachifm
@hax404

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.12, NixOS, 24.11 (Vicuna), 24.11pre660624.9f918d616c53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331851
