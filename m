From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {zenmonitor,linuxPackages.zenpower}: Switch to new upstreams and update
Date: Wed, 26 Mar 2025 20:17:17 +0000
Message-ID: <393199.r2718524874@nixpkgs.nixlore.dev>
In-Reply-To: <393199@nixpkgs.nixlore.dev>
References: <393199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393199#pullrequestreview-2718524874
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ignore the `linuxPackages_5_4_hardened.zenpower` failure, that didn't find the kernel in cache and was building it, so I killed it.

```
╰─λ file results/linuxPackages.zenpower-x86_64-linux/lib/modules/6.12.20/kernel/drivers/hwmon/zenpower/zenpower.ko
results/linuxPackages.zenpower-x86_64-linux/lib/modules/6.12.20/kernel/drivers/hwmon/zenpower/zenpower.ko: ELF 64-bit LSB relocatable, x86-64, version 1 (SYSV), BuildID[sha1]=420ea26874eb54f78f612998b0e983855f04818b, not stripped
```

```
╰─λ file results/linuxPackages_latest.zenpower-x86_64-linux/lib/modules/6.14.0/kernel/drivers/hwmon/zenpower/zenpower.ko
results/linuxPackages_latest.zenpower-x86_64-linux/lib/modules/6.14.0/kernel/drivers/hwmon/zenpower/zenpower.ko: ELF 64-bit LSB relocatable, x86-64, version 1 (SYSV), BuildID[sha1]=d1b5e204ecb5e3871951d8c8e2a06092ba62adf6, not strippe
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
