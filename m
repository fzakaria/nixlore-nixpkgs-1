From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Fri, 19 Jan 2024 12:24:30 +0000
Message-ID: <281858.c1900324090@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900324090
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently trying if this works: Adding pins for `cryptography_40` and thus required `pyopenssl` 23.1.1.
>
> Will report in a few minutes.

That seems to indeed get rid of the mentioned Python issues.

But this one still remains:
```
monA # [   24.891030] ceph-mgr[1097]: 2024-01-19T12:22:38.905+0000 7f04360b89c0 -1 mgr[py] Traceback (most recent call last):
monA # [   24.891675] ceph-mgr[1097]:   File "/nix/store/dsm04fps9pkhjlz885lk63bgisr4m1wv-ceph-18.2.1-lib/lib/ceph/mgr/k8sevents/__init__.py", line 1, in <module>
monA # [   24.892588] ceph-mgr[1097]:     from .module import Module
monA # [   24.893266] ceph-mgr[1097]:   File "/nix/store/dsm04fps9pkhjlz885lk63bgisr4m1wv-ceph-18.2.1-lib/lib/ceph/mgr/k8sevents/module.py", line 70, in <module>
monA # [   24.894867] ceph-mgr[1097]:     from kubernetes.client.models.v1_event import V1Event
monA # [   24.896086] ceph-mgr[1097]: ModuleNotFoundError: No module named 'kubernetes.client.models.v1_event'
```
Looks like this:

* https://tracker.ceph.com/issues/53044
* https://github.com/ceph/ceph/pull/43668
* https://tracker.ceph.com/issues/59852 (I commented)
* Commit that remoted `kubernetes.client.models.v1_event`: https://github.com/kubernetes-client/python/commit/c04e2f6ed02acbef186d50969931ab3cf9ab209d#diff-64d3d8da58fddca2ed360257976a6ab3e28fdc4805e3480d99af857ce914dc20L145
  * Github claims that the first release that's in is Python `kubernetes` [v19.15.0](https://github.com/kubernetes-client/python/releases/tag/v19.15.0)

But I don't understand how this worked so far, given that this is 2 years old, and nixpkgs already had the Python package `kubernetes > 11` for 2 years.

**Edit:**

A related isssue is #241482.

So probably this has been an issue for a while, now `ceph -s` surfaces it and thus the test hangs on the non-healthy status.
