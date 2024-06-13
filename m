From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Per-dataset password timeouts
Date: Thu, 13 Jun 2024 06:19:37 +0000
Message-ID: <319494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319494
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a proposal for an enhancement of the API for [boot.zfs.passwordTimeout](https://search.nixos.org/options?channel=24.05&show=boot.zfs.passwordTimeout&from=50&size=50&sort=relevance&type=packages&query=zfs).

Systems with a lot of ZFS pools often have different levels of importance for different encrypted datasets. For example, I have an `rpool`, which is absolutely critical for the system to boot, alongside a `storage` pool that stores on an external hard drive -- which isn't necessary for boot. It would be helpful to be able to tell NixOS to wait indefinitely for the `rpool`, but to timeout for the non-critical `storage` pool.

Ideally, one would be able to set a _default_ timeout, and then override it per-dataset.

This way, remotely managed systems aren't locked up with waiting for non-essential datasets, while critical ones can still wait for you (and be managed over SSH, potentially).

Relevant maintainers:
@ReneHollander
@raitobezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319494
