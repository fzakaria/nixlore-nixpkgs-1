From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-550.78
Date: Wed, 18 Sep 2024 15:30:00 +0000
Message-ID: <341844.c2358791770@nixpkgs.nixlore.dev>
In-Reply-To: <341844@nixpkgs.nixlore.dev>
References: <341844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341844#issuecomment-2358791770
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it means we need something like `zfs.latestCompatibleLinuxPackages` for nvidia. Or even some new construct that could allow specifying multiple latest compatible version and automatically use the most appropriate version.
> 
> I'm personally using both `nvidia` and `zfs` at the same time, so I would like my kernel to be the latest compatible with both.

Honestly part of the problem is bitrot, kernel updates get backported but the drivers that support those kernels don't. And generally I don't notice that the drivers become broken on stable until someone opens an issue about it.

Nvidia is generally quite good about keeping their supported drivers compatible with the latest kernels. What we really need is a way to handle driver backports without breaking the nvidia userspace when that update reaches stable users.
