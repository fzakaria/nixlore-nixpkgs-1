From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: only use squashfs threads=multi on supported kernels
Date: Wed, 13 Nov 2024 06:34:55 +0000
Message-ID: <342905.c2472573070@nixpkgs.nixlore.dev>
In-Reply-To: <342905@nixpkgs.nixlore.dev>
References: <342905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342905#issuecomment-2472573070
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I found this kind of unfortunate building a custom kernel config. I had to specifically turn on `CONFIG_SQUASHFS_CHOICE_DECOMP_BY_MOUNT` so it would install again. Otherwise the installer inexplicably fails because there is no `/dev/loop0` and the squashfs cannot be mounted.

@tpwrules
Right, the kernel config for this feature is not ideal; the mount option is only accessible in version 6.2+ or you can enable multi-threading by default but then you lack runtime control completely. If the mount option is used with an incompatible kernel config, it leads to a mount error.

To address this, I could condition the feature on a kernel features flag (eg.`boot.kernel.features.squashfsThreadsOption`) rather than a kernel version check.

However, this issue is part of a broader problem with unchecked and undocumented kernel configs in many nixpkgs modules. Adding assertions to validate configs is currently challenging as entries under `boot.kernel.features` have to be defined individually (there's no complete attrSet of the current nixosConfig's kernel config). 

Can you share how you're setting up your custom kernel config? I can look into how best to add assertions.
