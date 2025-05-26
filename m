From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Mon, 26 May 2025 05:54:34 +0000
Message-ID: <404864.rc2106565859@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087111@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106565859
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

Yes, it's for a personal project and far from ready for now, but I think an easy way to get the vmlinux.h would be useful in general. By the way, eventually I solved this problem with:
```
  vmlinux = pkgs.runCommandLocal "vmlinux.h" {} ''
    ${pkgs.linux-scripts}/bin/extract-vmlinux ${kernel}/bzImage > $out
  '';
```
I'm not sure if there are disadvantages compared to the method used in this PR, but it seems to work for me.
