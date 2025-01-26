From: "0x0013" <0x0013@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_rpi4.kernel for zfs or any kernel with overrides
Date: Sun, 26 Jan 2025 15:16:02 +0000
Message-ID: <376820.c2614464983@nixpkgs.nixlore.dev>
In-Reply-To: <376820@nixpkgs.nixlore.dev>
References: <376820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376820#issuecomment-2614464983
X-GitHub-Login: 0x0013
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the same issue. I'm using `overrideAttrs` on `linuxManualConfig` to apply a workaround by appending custom commands to `configurePhase` script. For my specific configuration, the kernel fails to build without the override I've applied.

After #376078 the kernel fails to build for me on a host with ZFS enabled, however, the nearly identical configuration still builds on my other hosts which don't have ZFS. After inspecting the temp files during the build on the problematic system, it seems my custom additions I've added in `configurePhase` override are missing.

Pinning nixpkgs to before #376078 allows the build to succeed.
