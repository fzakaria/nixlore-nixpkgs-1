From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: ipxe is passed as directory (of the package) but not the firmware file
Date: Mon, 21 Oct 2024 08:19:57 +0000
Message-ID: <350179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350179
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
[root@xen-dom0:~]# cat test.cfg
name = "really-simple-guest"
type = "hvm"
memory = 1024
vcpus = 2
vnc = 1
vncdisplay = 1
vnclisten= "0.0.0.0"
on_poweroff = "destroy"
on_reboot = "restart"
on_crash = "restart"

[root@xen-dom0:~]# xl create test.cfg
Parsing config from test.cfg
libxl: info: libxl_create.c:122:libxl__domain_build_info_setdefault: qemu-xen is unavailable, using qemu-xen-traditional instead: No such file or directory
xc: error: panic: xg_dom_core.c:248: failed to mmap file '/nix/store/16n60az8dd88jri88bk45h0h58d8g4yi-ipxe-1.21.1-unstable-2024-09-27': No such device: Internal error
libxl: error: libxl_dom.c:1006:libxl__domain_firmware: failed to load IPXE /nix/store/16n60az8dd88jri88bk45h0h58d8g4yi-ipxe-1.21.1-unstable-2024-09-27 (-1): No such device
libxl: error: libxl_dom.c:1103:libxl__build_hvm: initializing domain firmware failed
libxl: error: libxl_create.c:1675:domcreate_rebuild_done: Domain 5:cannot (re-)build domain: -3
libxl: error: libxl_domain.c:354:libxl_domain_info: Domain 5:Getting domain info: No such process
libxl: error: libxl_domain.c:1179:libxl__destroy_domid: Domain 5:Non-existant domain
libxl: error: libxl_domain.c:1133:domain_destroy_callback: Domain 5:Unable to destroy guest
libxl: error: libxl_domain.c:1060:domain_destroy_cb: Domain 5:Destruction of domain failed
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build and deploy the system with the current `master` of `nixpkgs`
2. Start a simple (or any) HVM domU with `xl create`

### Expected behavior
The domU just being created and booted.

### Additional context
I'm currently testing with `github:NixOS/nixpkgs/9c9383fcf64ee0a7747b6b9185032da2fb91d528`.

### Notify maintainers
@NixOS/xen-project 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350179
