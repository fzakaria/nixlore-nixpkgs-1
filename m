From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 20 Aug 2024 17:19:25 +0000
Message-ID: <324911.c2299365966@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2299365966
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I found that I can't get Dom0 booting properly if it's a legacy BIOS installation of NixOS. Relevant `dmesg` outputs on the same hardware (i7-9700 with B360M):

```
[    0.364802] stage-1-init: [Tue Aug 20 17:05:08 UTC 2024] loading module xenfs...
[    0.390444] stage-1-init: [Tue Aug 20 17:05:08 UTC 2024] modprobe: ERROR: could not insert 'xenfs': No such device
[    0.391094] stage-1-init: [Tue Aug 20 17:05:08 UTC 2024] loading module dm_mod...
[    0.391957] stage-1-init: [Tue Aug 20 17:05:08 UTC 2024] running udev...

(...)

[    2.112147] systemd[1]: /etc/systemd/system/xen-qemu-dom0-disk-backend.service:11: PIDFile= references a path below legacy directory /var/run/, updating /var/run/xen/qemu-dom0.pid → /run/xen/qemu-dom0.pid; please update the unit file accordingly.
[    2.112821] systemd[1]: xen-qemu-dom0-disk-backend.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
[    2.146265] systemd[1]: xen-qemu-dom0-disk-backend.service: Cannot add dependency job, ignoring: Unit xen-qemu-dom0-disk-backend.service has a bad unit file setting.

(...)

[    2.169175] systemd[1]: Mount /proc/xen files was skipped because of an unmet condition check (ConditionPathExists=/proc/xen).
```

I can't see the booting process of the Xen kernel (prefixed by `(XEN)`). The `xl` command is available but complains the following regardless.

```
xencall: error: Could not obtain handle on privileged command interface: No such file or directory
libxl: error: libxl.c:102:libxl_ctx_alloc: cannot open libxc handle: No such file or directory
cannot init xl context
```

It feels weird to catch a regression this late (if it really is), or, did I miss something?
