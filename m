From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 28 May 2025 02:00:43 +0000
Message-ID: <404864.rc2110720351@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087111@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2110720351
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -87,6 +88,10 @@
>    bpftools,
>    libbpf,
>  
> +  # vmlinux.h file containing the kernel's BTF information,
> +  # used throughout systemd's BPF programs.
> +  vmlinux-h ? "${callPackage ./vmlinux-btf.nix { }}/vmlinux.h",

That makes sense. Ideally, we can just have a recent-enough kitchen sink vmlinux.h in Nixpkgs with everything everyone needs enabled, which should work for your case.
