From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 21 Aug 2024 03:34:29 +0000
Message-ID: <324911.c2300573373@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2300573373
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly unrelated but did you manage to load the `hugetlbfs` module? I tried testing Xen on a legacy BIOS NixOS installation, and couldn't get past that error.

Yes, in the `dmesg` output
```
[    0.126315] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[    0.126315] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
[    0.126315] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[    0.126315] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
```

And

```
[root@nixos:~]# mount | grep hugetlbfs
hugetlbfs on /dev/hugepages type hugetlbfs (rw,nosuid,nodev,relatime,pagesize=2M)
```

also shows the `hugepages` is mounted.

> Your issue seems to be related to the xenfs module itself. If you can reach a root shell, could you try loading the xenfs module, mounting /proc/xen and restarting the systemd services?

I tried `[ "xenfs" ]` on `boot.kernelModules` and the stage 1 init is still complaining about no such device, and `mount -t xenfs none /proc/xen` gives

```
mount: /proc/xen: unknown filesystem type 'xenfs'.
       dmesg(1) may have more information after failed mount system call.
```
