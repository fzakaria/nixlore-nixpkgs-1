From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Thu, 18 Jan 2024 23:05:49 +0000
Message-ID: <281858.c1899358602@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more useful: https://forum.proxmox.com/threads/ceph-warning-post-upgrade-to-v8.129371/page-5#post-610330

(In this thread is also the person who [posted the above `ceph-users` link](https://forum.proxmox.com/threads/ceph-warning-post-upgrade-to-v8.129371/#post-568923).)

From there:

* https://github.com/ceph/ceph/pull/54710
  * https://github.com/ceph/ceph/pull/54710#issuecomment-1831747798
    > the dashboard is simply not functional with more recent versions of pyo3 (such as the one in bookworm or later)
* https://tracker.ceph.com/issues/63529
  * > Python Sub-Interpreter Model Used by ceph-mgr Incompatible With Python Modules Based on PyO3
  * This is the upstream issue that tracks that new `cryptography` versions don't work.

And a very useful summary:

* https://github.com/bazaah/aur-ceph/issues/20

So this effectively breaks the `mgr`.
