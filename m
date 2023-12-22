From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Fri, 22 Dec 2023 13:09:33 +0000
Message-ID: <275820.rc1435042517@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434253205@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434253205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1435042517
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -6,6 +6,7 @@
>  , CoreServices, Cocoa, Hypervisor, rez, setfile, vmnet
>  , guestAgentSupport ? (with stdenv.hostPlatform; isLinux || isNetBSD || isOpenBSD || isSunOS || isWindows) && !toolsOnly
>  , numaSupport ? stdenv.isLinux && !stdenv.isAarch32 && !toolsOnly, numactl
> +, waylandForwardingSupport ? stdenv.isLinux && !nixosTestRunner && !toolsOnly, rutabaga-gfx-ffi

I would leave this to someone, who can actually test the build on macOS. Especially the graphical part.
