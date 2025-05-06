From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Tue, 06 May 2025 21:46:28 +0000
Message-ID: <404715.rc2076369685@nixpkgs.nixlore.dev>
In-Reply-To: <404715.patch.c5a458434f10@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev> <404715.patch.c5a458434f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715#discussion_r2076369685
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
> @@ -0,0 +1,78 @@
> [...]
> +  flex,
> +  pahole,
> +  bpftools,
> +}:
> +let
> +  # Create a minimal kernel config file, which is sufficient for the BTF
> +  # that systemd uses.
> +  configfile = stdenv.mkDerivation {

Why can't this be `(linuxConfig ...).overrideAttrs { postBuild = ...; }`?
