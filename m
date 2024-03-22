From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel: fix builds for linux_lqx and linux_{4_19,5_4}_hardened
Date: Fri, 22 Mar 2024 13:57:36 +0000
Message-ID: <298049.rc1535630024@nixpkgs.nixlore.dev>
In-Reply-To: <298049.rc1535628004@nixpkgs.nixlore.dev>
References: <298049@nixpkgs.nixlore.dev> <298049.rc1535628004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298049#discussion_r1535630024
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk-kmods/default.nix b/pkgs/os-specific/linux/dpdk-kmods/default.nix
> @@ -32,6 +32,5 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      maintainers = [ maintainers.mic92 ];
>      platforms = platforms.linux;
> -    broken = kernel.isHardened;

> Finally, I marked dpdk-kmods as broken for hardened kernels in https://github.com/NixOS/nixpkgs/pull/297787, but they weren't, the kernel build itself was the problem. So we undo that change here.
