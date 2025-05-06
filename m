From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Tue, 06 May 2025 21:41:51 +0000
Message-ID: <404715.rc2076353769@nixpkgs.nixlore.dev>
In-Reply-To: <404715.patch.227700a843f4@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev> <404715.patch.227700a843f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715#discussion_r2076353769
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -87,6 +88,12 @@
>    bpftools,
>    libbpf,
>  
> +  # vmlinux.h file containing the kernel's BTF information,
> +  # used throughout systemd's BPF programs.
> +  # When building systemd for a customized kernel, you'll want

Would I want to do that? I think no, these are basically `linuxHeaders`. While it might make sense to make this overridable, I think the comment makes the weird suggestion that `vmlinux.h` needs to be "synchronized" with the kernel which is just not necessary.
