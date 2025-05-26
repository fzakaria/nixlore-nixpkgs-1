From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Mon, 26 May 2025 08:33:05 +0000
Message-ID: <404864.rc2106835397@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087111@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106835397
X-GitHub-Login: rnhmjoj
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

- Sorry for the bad naming in the example: it builds the vmlinux ELF. I needed vmlinux to generate vmlinux.h later, with `bpftool`. Same as you do, I think.

- Maybe, but at least a user can just supply a kernel binary, rather than the sources to generate this infos. It seems more convenient to me.
