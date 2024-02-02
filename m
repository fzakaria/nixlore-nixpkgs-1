From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Linux kernel updates 2024-02-01
Date: Fri, 02 Feb 2024 11:59:38 +0000
Message-ID: <285502.c1923665863@nixpkgs.nixlore.dev>
In-Reply-To: <285502@nixpkgs.nixlore.dev>
References: <285502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285502#issuecomment-1923665863
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected nvidia build issue to this  1eb315f20dc568220f5f73c6e850851005daa9a1 
6.6.15 upgrade breaks nvidia-x11

```
error: builder for '/nix/store/zi4id3fmccf6imsvhg32cylh44r0fvj3-nvidia-x11-545.29.06-6.6.15.drv' failed with exit code 2;
       last 10 log lines:
       >   MODPOST /build/NVIDIA-Linux-x86_64-545.29.06/kernel/Module.symvers
       > ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__rcu_read_unlock'
       > ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__rcu_read_lock'
       > make[4]: *** [/nix/store/ry1k4zwx3dsf3aqw8rfc7r6rfryspiln-linux-6.6.15-dev/lib/modules/6.6.15/source/scripts/Makefile.modpost:145: /build/NVIDIA-Linux-x86_64-545.29.06/kernel/Module.symvers] Error 1
       > make[3]: *** [/nix/store/ry1k4zwx3dsf3aqw8rfc7r6rfryspiln-linux-6.6.15-dev/lib/modules/6.6.15/source/Makefile:1865: modpost] Error 2
       > make[2]: *** [/nix/store/ry1k4zwx3dsf3aqw8rfc7r6rfryspiln-linux-6.6.15-dev/lib/modules/6.6.15/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/ry1k4zwx3dsf3aqw8rfc7r6rfryspiln-linux-6.6.15-dev/lib/modules/6.6.15/build'
       > make[1]: *** [Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/ry1k4zwx3dsf3aqw8rfc7r6rfryspiln-linux-6.6.15-dev/lib/modules/6.6.15/source'
       > make: *** [Makefile:82: modules] Error 2
       For full logs, run 'nix log /nix/store/zi4id3fmccf6imsvhg32cylh44r0fvj3-nvidia-x11-545.29.06-6.6.15.drv'.
```
