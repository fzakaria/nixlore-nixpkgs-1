From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Faster SquashFS decompression of Nix Store
Date: Wed, 11 Sep 2024 11:46:33 +0000
Message-ID: <341149.c2343446047@nixpkgs.nixlore.dev>
In-Reply-To: <341149@nixpkgs.nixlore.dev>
References: <341149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341149#issuecomment-2343446047
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth enabling SQUASHFS_COMPILE_DECOMP_MULTI/SQUASHFS_COMPILE_DECOMP_MULTI_PERCPU and removing CONFIG_SQUASHFS_CHOICE_DECOMP_BY_MOUNT in the kernel config. So that squashfs uses parallel decompression by default, thus removing the need to always specify threads=multi.
