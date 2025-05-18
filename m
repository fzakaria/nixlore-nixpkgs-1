From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 18 May 2025 17:59:24 +0000
Message-ID: <404864.rc2094590115@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087225@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2094590115
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
> @@ -0,0 +1,59 @@
> [...]
> +let
> +  # Create a minimal kernel config file, which is sufficient for the BTF
> +  # that systemd uses.
> +  configfile =
> +    (linuxConfig {
> +      inherit (linuxHeaders) src;
> +      makeTarget = "allnoconfig";
> +    }).overrideAttrs

Alright, so add a generic way to add extra configuration options to `linuxConfig`?
