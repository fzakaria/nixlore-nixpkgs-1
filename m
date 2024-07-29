From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 19:21:04 +0000
Message-ID: <330917.c2256722989@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2256722989
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just applying the patches is not enough. CachyOS kernels also have some config changes that are applied conditionally in the `PKGBUILD` depending on some configuration flags. 

For example, it sets some options depending on the scheduler type: https://github.com/CachyOS/linux-cachyos/blob/9dbb31a8ae936730d4850af48dc892ea65876c81/linux-cachyos/PKGBUILD#L301-L310

You would have to check which config changes get applied for e.g. the default config (sched_ext + bore) and replicate them here, passing similar configuration flags in `structuredExtraConfig`. 

There are also changes in the kernel config file itself – they're mostly irrelevant config syncs from the Arch Linux default kernel, but there are sometimes notable changes such as this one: https://github.com/CachyOS/linux-cachyos/commit/ad001a5708e240e21a8a55785c58dcbd7aa72e1f. You'd also have to replicate that here to get a similar kernel.
