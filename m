From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Mon, 12 May 2025 18:35:35 +0000
Message-ID: <404864.rc2085240820@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2085240820
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -543,6 +550,11 @@ stdenv.mkDerivation (finalAttrs: {
>        (lib.mesonEnable "remote" withRemote)
>        (lib.mesonEnable "microhttpd" withRemote)
>  
> +      # BPF
> +      (lib.mesonEnable "bpf-framework" withLibBPF)
> +      (lib.mesonOption "vmlinux-h" "provided")
> +      (lib.mesonOption "vmlinux-h-path" vmlinux-h)

These should not be provided when `withLibBPF = false`, right? Otherwise `vmlinux-h` will be built as an input when it isn't even used.
