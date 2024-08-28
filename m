From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 28 Aug 2024 08:21:25 +0000
Message-ID: <324911.c2314651875@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2314651875
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce it either. I did a quick test on this, starting from 4.16 and then updating it all the way to 4.19 without rebooting.

In my tests, `xl` command will refuse to work after that, and `/sys/hypervisor/version` still shows the previous version number, which makes sense, I can't imagine if the underlying hypervisor can be updated when the whole system is running as Dom0 above. 

```
[root@xen-test:~]# xl info
libxl: error: libxl_utils.c:815:libxl_cpu_bitmap_alloc: failed to retrieve the maximum number of cpus
libxl: error: libxl_utils.c:815:libxl_cpu_bitmap_alloc: failed to retrieve the maximum number of cpus
libxl: error: libxl_utils.c:815:libxl_cpu_bitmap_alloc: failed to retrieve the maximum number of cpus
host                   : xen-test
release                : 6.6.47
version                : #1-NixOS SMP PREEMPT_DYNAMIC Mon Aug 19 04:04:32 UTC 2024
machine                : x86_64
libxl: error: libxl.c:361:libxl_get_physinfo: getting physinfo: Permission denied
libxl_physinfo failed.
libxl: error: libxl_sched.c:166:libxl_get_scheduler: getting current scheduler id: Permission denied
get_scheduler sysctl failed.
xend_config_format     : 4

[root@xen-test:~]# xl list
libxl: error: libxl_utils.c:815:libxl_cpu_bitmap_alloc: failed to retrieve the maximum number of cpus
libxl: error: libxl_utils.c:815:libxl_cpu_bitmap_alloc: failed to retrieve the maximum number of cpus
libxl: error: libxl_utils.c:815:libxl_cpu_bitmap_alloc: failed to retrieve the maximum number of cpus
libxl: error: libxl_domain.c:335:libxl_list_domain: getting domain info list: Permission denied
libxl_list_domain failed.

[root@xen-test:~]# cat /sys/hypervisor/version/major
4

[root@xen-test:~]# cat /sys/hypervisor/version/minor
16
```

Nothing is failed however, including `xen-watchdog`.

```
[root@xen-test:~]# systemctl list-units --failed
  UNIT LOAD ACTIVE SUB DESCRIPTION

0 loaded units listed.
```
