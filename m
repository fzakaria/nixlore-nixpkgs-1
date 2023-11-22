From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11 with linuxPackages_latest
Date: Wed, 22 Nov 2023 16:35:14 +0000
Message-ID: <269037.c1823104535@nixpkgs.nixlore.dev>
In-Reply-To: <269037@nixpkgs.nixlore.dev>
References: <269037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269037#issuecomment-1823104535
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Individual driver versions tend to only be supported until a superceding version is released, leading to issues between older driver versions and newer kernels.

Well, the incompatibility was always there.

That's why the driver should mark itself as broken as soon as it encounters a kernel ABI newer than the last known good ABI.

> * The nvidia userspace libraries are hardcoded to their respective kernel module version, so backporting would result in breaking running systems when their versions become mismatched during an update.

This issue will always exist; in any distro.

We have the luxury of potentially working around the issue using hack (as described in #255070) but I don't think we should pay much attention to that issue. It's up to Nvidia to get their shit together and provide stable kernel APIs like everyone else does.

> I generally keep an eye on the unstable branch and whether the current drivers compile, but nobody really checks the stable channels until a report comes in.

Marking the drivers as broken on "unknown" kernel versions will systemise this process and also speed it up because the time until "a report comes in" will be instantly after the kernel ABI changes as your system would simply not even eval.

> someone will need to take responsibility for maintaining this on the stable branch since we can't synchronize it with the unstable branch without updating the driver version.

This systemisation will lead to easier backports. Ideally, all it should take to backport is just attaching a backport label to every PR which bumps version compats.

You should be backporting all version bumps anyways (security bugs say hello). The only difference between unstable and stable should be that `nvidia_stable = nvidia_xyz;` rather than `nvidia_latest` perhaps and that shouldn't interfere with the compatibility declarations.
