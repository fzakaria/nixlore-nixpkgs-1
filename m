From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Revert #16903 zfs: Force sync on shutdown
Date: Thu, 19 Sep 2024 12:03:43 +0000
Message-ID: <343014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343014
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Half of my `zpool history` is the `zfs set nixos:shutdown-time=...` message set in #16903 by @Baughn 

And that PR explicitly modifies the behaviour of ZFS' `sync=disabled`; I don't think we should go against the users that decide to use that feature.

And for the large majority who left sync enabled, it's not doing much aside from setting a timestamp

Overall, I suggest removing this overriding behaviour.

### Steps to reproduce

1. use ZFS on NixOS
2. reboot
3. check the output of `zpool history`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343014
