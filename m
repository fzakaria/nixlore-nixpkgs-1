From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Mon, 26 May 2025 07:11:02 +0000
Message-ID: <404864.rc2106702284@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087111@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106702284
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

@rnhmjoj Hmm, your example raises more questions than it answers:

- Do you need `vmlinux`? or `vmlinux.h`? the two have different usages and it won't make sense to use the same approach for both. If your project depends on the kernel it does not make sense to use a generic `vmlinux.h`.
- `extract-vmlinux` seems to be a horrible hack for something that we can just use `${kernel.dev}/vmlinux` for. Even if it works you need to un-hardcode `bzImage` for other platform's sake
