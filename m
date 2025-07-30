From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Wed, 30 Jul 2025 08:59:39 +0000
Message-ID: <413932.c3135427740@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3135427740
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brianmay,

see here: https://github.com/komar007/komar-os/commit/f007a0279dee418109da0538836728f1593623a4

It looks like the granularity of kernels in nixos is down to minor version, but I didn't research the topic any further. I did manage to find some yaml or json file in nixpkgs repo which specifies which patch kernel version is being used for each major, minor version in the package name and based on that found a commit which has the version I wanted. I don't remember where this file is, but I can find it when I have a moment.

Then, as you can see in the commit, I added a separate nixpkgs flake input with an old commit that had the kernel version I wanted, and then used `boot.kernelPackages` to select this kernel.
