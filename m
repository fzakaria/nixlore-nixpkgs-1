From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 22 Dec 2024 13:15:28 +0000
Message-ID: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Since upgrading to `d3c42f187194c26d9f0309a8ecc469d6c878ce33`, which set `networking.wireguard.useNetworkd = true;` by default, wireguard is failing to come up with:

```
 (udev-worker)[1096]: wg2: Process '/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/sh -c 'echo 0 > /proc/sys/net/ipv6/conf/wg2/use_tempaddr'' failed with exit code 1.
```

The underlying cause is that ipv6 is disabled via `boot.kernelParams = [ "ipv6.disable=1" ];`, and the file doesn't exist.

## Notify maintainers

cc @misuzu @Majiir

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367370
