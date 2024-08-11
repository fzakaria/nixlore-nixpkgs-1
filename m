From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser crashes when using bridges
Date: Sun, 11 Aug 2024 16:59:40 +0000
Message-ID: <331851.c2282824796@nixpkgs.nixlore.dev>
In-Reply-To: <331851@nixpkgs.nixlore.dev>
References: <331851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331851#issuecomment-2282824796
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still crashes when bridges are enabled for me. Works *without* bridges though. 

```
2024-08-11 16:56:28.417 [NOTICE] DisableNetwork is set. Tor will not make or accept non-control network connections. Shutting down all existing connections.
2024-08-11 16:56:31.218 [NOTICE] Opening Socks listener on /run/user/1000/Tor/socks.socket
2024-08-11 16:56:31.218 [NOTICE] Opened Socks listener connection (ready) on /run/user/1000/Tor/socks.socket
2024-08-11 16:56:31.349 [WARN] Managed proxy "/nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird" process terminated with status code 139
2024-08-11 16:56:31.349 [ERR] tor_assertion_failed_(): Bug: src/feature/client/transports.c:519: proxy_prepare_for_restart: Assertion mp->conf_state == PT_PROTO_COMPLETED failed; aborting. (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug: Tor 0.4.8.12 (git-2beaa7557c3c93ec): Assertion mp->conf_state == PT_PROTO_COMPLETED failed in proxy_prepare_for_restart at src/feature/client/transports.c:519: . Stack trace: (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(log_backtrace_impl+0x57) [0x559069ce5dc7] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(tor_assertion_failed_+0x148) [0x559069cf0de8] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(+0xc37d2) [0x559069cc37d2] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(+0xc5117) [0x559069cc5117] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(process_notify_event_exit+0x4b) [0x559069cfaa8b] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.350 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(notify_pending_waitpid_callbacks+0xe9) [0x559069cfc419] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/libevent-2.1.so.7(+0x1fcda) [0x7f47d741fcda] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/libevent-2.1.so.7(event_base_loop+0x4d7) [0x7f47d74204f7] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(do_main_loop+0xdd) [0x559069c6c6ed] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(tor_run_main+0x1d5) [0x559069c67fe5] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(tor_main+0x49) [0x559069c643f9] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(main+0x19) [0x559069c63fd9] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6(+0x2a14e) [0x7f47d663314e] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7f47d6633209] (on Tor 0.4.8.12 2beaa7557c3c93ec)
2024-08-11 16:56:31.351 [ERR] Bug:     /nix/store/6r8hg9w0xa38n60yxfwfd6q9nf29nxm4-tor-browser-13.5.2/share/tor-browser/TorBrowser/Tor/tor(_start+0x2a) [0x559069c6402a] (on Tor 0.4.8.12 2beaa7557c3c93ec)
```
