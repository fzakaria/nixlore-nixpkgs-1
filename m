From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.1 -> 18.2.4
Date: Mon, 05 Aug 2024 07:59:42 +0000
Message-ID: <330226.c2268421031@nixpkgs.nixlore.dev>
In-Reply-To: <330226@nixpkgs.nixlore.dev>
References: <330226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330226#issuecomment-2268421031
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building the bluestore test, I noticed that some ceph-mgr modules failed to load with this error:

```
monA # [  564.321835] ceph-mgr[1335]: ImportError: cannot import name 'packaging' from 'pkg_resources' (/nix/store/fm6kykmcz8c6542wzrn4rchdpkxxcidv-python3-3.11.9-env/lib/python3.11/site-packages/pkg_resources/__init__.py)
monA # [  564.326565] ceph-mgr[1335]: 2024-08-05T07:20:27.985+0000 7f5b8df829c0 -1 mgr[py] Class not found in module 'prometheus'
monA # [  564.329929] ceph-mgr[1335]: 2024-08-05T07:20:27.985+0000 7f5b8df829c0 -1 mgr[py] Error loading module 'prometheus': (2) No such file or directory
monA # [  568.813149] ceph-mgr[1335]: 2024-08-05T07:20:32.476+0000 7f5b8df829c0 -1 mgr[py] Module snap_schedule has missing NOTIFY_TYPES member
monA # [  583.173740] ceph-mgr[1335]: 2024-08-05T07:20:46.835+0000 7f5b8df829c0 -1 mgr[py] Module nfs has missing NOTIFY_TYPES member
monA # [  583.182422] ceph-mgr[1335]: 2024-08-05T07:20:46.841+0000 7f5b8df829c0 -1 log_channel(cluster) log [ERR] : Failed to load ceph-mgr modules: diskprediction_local, prometheus
```

[This issue](https://github.com/aws-neuron/aws-neuron-sdk/issues/893) indicates that it's caused by setuptools 70.0.0 changing its package structure. While someone did start a PR backporting a fix to Ceph Reef [here](https://github.com/ceph/ceph/pull/58624), it hasn't seen much traction in 3 weeks. We could either wait for it to get merged, or pin setuptools to the latest pre-70.0.0 version (69.5.1).
