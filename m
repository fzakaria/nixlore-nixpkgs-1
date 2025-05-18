From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 18 May 2025 07:38:35 +0000
Message-ID: <404864.rc2094415841@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087111@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2094415841
X-GitHub-Login: msanft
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

I don't think this would need to happen in this PR? These files are inherently use-case-specific, and unless we want to build one from linuxLates (which we opted against for rebuild reasons), I don't think this makes a lot of sense.
