From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11 with linuxPackages_latest
Date: Wed, 22 Nov 2023 14:56:19 +0000
Message-ID: <269037.c1822926659@nixpkgs.nixlore.dev>
In-Reply-To: <269037@nixpkgs.nixlore.dev>
References: <269037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269037#issuecomment-1822926659
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly because the nvidia drivers are in an awkward spot:
- Individual driver versions tend to only be supported until a superceding version is released, leading to issues between older driver versions and newer kernels.
- The nvidia userspace libraries are hardcoded to their respective kernel module version, so backporting would result in breaking running systems when their versions become mismatched during an update. #255070
- I generally keep an eye on the unstable branch and whether the current drivers compile, but nobody really checks the stable channels until a report comes in.

Explicitly marking a supported latest version like zfs is possible, but someone will need to take responsibility for maintaining this on the stable branch since we can't synchronize it with the unstable branch without updating the driver version.
