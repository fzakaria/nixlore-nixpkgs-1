From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sat, 17 May 2025 10:29:40 +0000
Message-ID: <404864.rc2094087111@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2094087111
X-GitHub-Login: alyssais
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

We might end up needing this for packages that use bpf CO-RE other than systemd, right? Why not make it a top-level attribute?
