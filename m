From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Thu, 12 Jun 2025 16:40:28 +0000
Message-ID: <409766.c2967531002@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2967531002
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be because the server doesn't respond if the symlink to the server root changes. The `watcher` does the following on rebuild according to `set -x`:
```
watcher + rm -rf /tmp/nix-shell-55915-0/tmp.qY98ECZBn3/serve
watcher + ln -sf /nix/store/yhihni4sbz2lxjmhzxdw8bg5357akyjh-nixos-manual-html /tmp/nix-shell-55915-0/tmp.qY98ECZBn3/serve
```

I initially made this PR so that the "open the page automatically" feature would be more consistent (more modern implementation), but even with `--hard` the server doesn't seem to want to reload.

I made a small tweak to the source code: debug print every single inotify event that it enounters, and apparently there is no "the root directory is a different link now" event or something:

```
[2025-06-12T16:14:11Z INFO  live_server::http_layer::listener] Listening on http://192.168.2.75:34135/
[2025-06-12T16:14:11Z INFO  live_server::file_layer::watcher] Listening on /nix/store/aqxk2fpgzgxjdan32p0qq5cdmnyv4hg8-nixos-manual-html
[2025-06-12T16:14:11Z DEBUG live_server::file_layer::watcher] Got event: DebouncedEvent { event: Event { kind: Access(Open(Any)), paths: ["/nix/store/aqxk2fpgzgxjdan32p0qq5cdmnyv4hg8-nixos-manual-html/share"], attr:tracker: None, attr:flag: None, attr:info: None, attr:source: None }, time: Instant { tv_sec: 27892, tv_nsec: 855174094 } }
[2025-06-12T16:14:11Z DEBUG live_server::file_layer::watcher] Got event: DebouncedEvent { event: Event { kind: Access(Open(Any)), paths: ["/nix/store/aqxk2fpgzgxjdan32p0qq5cdmnyv4hg8-nixos-manual-html/share/doc"], attr:tracker: None, attr:flag: None, attr:info: None, attr:source: None }, time: Instant { tv_sec: 27892, tv_nsec: 855189413 } }
[2025-06-12T16:14:11Z DEBUG live_server::file_layer::watcher] Got event: DebouncedEvent { event: Event { kind: Access(Open(Any)), paths: ["/nix/store/aqxk2fpgzgxjdan32p0qq5cdmnyv4hg8-nixos-manual-html/share/doc/nixos"], attr:tracker: None, attr:flag: None, attr:info: None, attr:source: None }, time: Instant { tv_sec: 27892, tv_nsec: 855198079 } }
[2025-06-12T16:14:11Z DEBUG live_server::file_layer::watcher] Got event: DebouncedEvent { event: Event { kind: Access(Open(Any)), paths: ["/nix/store/aqxk2fpgzgxjdan32p0qq5cdmnyv4hg8-nixos-manual-html/share/doc/nixos/highlightjs"], attr:tracker: None, attr:flag: None, attr:info: None, attr:source: None }, time: Instant { tv_sec: 27892, tv_nsec: 855208479 } }
[2025-06-12T16:14:11Z DEBUG live_server::file_layer::watcher] Got event: DebouncedEvent { event: Event { kind: Access(Open(Any)), paths: ["/nix/store/aqxk2fpgzgxjdan32p0qq5cdmnyv4hg8-nixos-manual-html/nix-support"], attr:tracker: None, attr:flag: None, attr:info: None, attr:source: None }, time: Instant { tv_sec: 27892, tv_nsec: 855231432 } }
[ rebuild begins here, no more logs during or after the rebuild ]
```
