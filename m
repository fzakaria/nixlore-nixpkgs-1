From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:48:51 +0000
Message-ID: <275820.rc1434298536@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434253205@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434253205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434298536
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

Ok, but the qemu library seems to specifically use wayland on the host? Not sure how this is supposed to work on macOS.
