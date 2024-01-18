From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Thu, 18 Jan 2024 21:45:15 +0000
Message-ID: <281858.c1899251342@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899251342
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS tests are hanging

@lejonet or anybody who knows:

How does one debug these tests? E.g. because of https://github.com/NixOS/nixpkgs/blob/0d9f8df9f4a57b0f2b60b1bfdad5f152fe9a5826/nixos/tests/ceph-single-node.nix#L41

One cannot start the VM with

```sh
QEMU_NET_OPTS="hostfwd=tcp:127.0.0.1:2222-:22" $(NIX_PATH=nixpkgs=. nix-build --no-out-link -A ceph.tests.ceph-single-node.driverInteractive)/bin/nixos-test-driver
```

to get SSH into the machine to investigate `ceph status` while the test is running, because the normal QEMU networking seems to be disabled.
