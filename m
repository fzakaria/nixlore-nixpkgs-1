From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Mon, 30 Dec 2024 17:37:25 +0000
Message-ID: <369375.c2565751414@nixpkgs.nixlore.dev>
In-Reply-To: <369375@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#issuecomment-2565751414
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected it to https://github.com/mchehab/rasdaemon/commit/d22ed5ef1880f81cafe0b18fe4c121da4ea4950f

```shellsession
$ nix run nixpkgs#nix-update -- --version 7575b78d3ca7ea53c41ba34d168e43e13da6652e rasdaemon
$ nix-build -A rasdaemon.passthru.tests
/nix/store/a9n3wqcg05hmch2gima90wic4qsh0m8k-vm-test-run-rasdaemon
```

```shellsession
$ nix run nixpkgs#nix-update -- --version d22ed5ef1880f81cafe0b18fe4c121da4ea4950f rasdaemon
$ nix-build -A rasdaemon.passthru.tests
...
machine: must succeed: ls -alh /var/lib/rasdaemon/ | tee /dev/stderr
machine # total 8.0K
machine # drwxr-xr-x 2 root root 4.0K Dec 30 17:36 .
machine # drwxr-xr-x 9 root root 4.0K Dec 30 17:36 ..
...
machine: must succeed: ras-mc-ctl --errors | tee /dev/stderr | grep -q 'No .* errors.'
machine # DBD::SQLite::db prepare failed: no such table: mc_event at /run/current-system/sw/bin/ras-mc-ctl line 1751.
machine # ras-mc-ctl: Error: mc_event table missing from /var/lib/rasdaemon/ras-mc_event.db. Run 'rasdaemon --record'.
```
