From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 535.43.24 -> 535.43.25
Date: Sat, 03 Feb 2024 11:44:42 +0000
Message-ID: <286048.c1925295533@nixpkgs.nixlore.dev>
In-Reply-To: <286048@nixpkgs.nixlore.dev>
References: <286048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286048#issuecomment-1925295533
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the proprietary module is running into GPL issue:
```console
ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__rcu_read_lock'
ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__rcu_read_unlock'
```

https://github.com/NVIDIA/open-gpu-kernel-modules/issues/594#issuecomment-1921251772

I will make a separate PR to fix this issue since it also affects the other releases and probably needs to be backported.
