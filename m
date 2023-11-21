From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11 with linuxPackages_latest
Date: Tue, 21 Nov 2023 20:40:59 +0000
Message-ID: <269037.c1821645039@nixpkgs.nixlore.dev>
In-Reply-To: <269037@nixpkgs.nixlore.dev>
References: <269037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269037#issuecomment-1821645039
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that nvidia driver updates don't get backported while linux kernel updates do. And it looks like the `nvidiaPackages.latest` release shipped with `nixos-23.05` is not compatible with linux 6.6.

You can probably use `linuxPackages_6_5` until nixos `23.11` releases, which includes the latest nvidia driver and works with all new kernels.
