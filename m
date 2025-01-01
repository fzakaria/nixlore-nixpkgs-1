From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bug: bitcoind: custom dataDir must be string
Date: Wed, 01 Jan 2025 07:22:49 +0000
Message-ID: <369885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369885
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing bitcoind from nixos-unstable, ran into an issue when setting custom dataDir.

When setting as a path, which man configuration.nix states the value should be, the service fails to start giving error about writing to nix store.

When changing this to a string, the service then starts as expected using the custom dataDir.

Failing config looks like this:
``` services.bitcoind.bitcoin.dataDir = /path/to/directory;```
working config looks like:
```services.bitcoind.bitcoin.dataDir = "/path/to/directory";```

it builds fine either way, but journalctrl shows the startup errors when the path isn't surrounded by quotes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369885
