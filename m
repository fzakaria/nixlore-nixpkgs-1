From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 14 May 2025 13:35:09 +0000
Message-ID: <404864.rc2088967551@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2085253608@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2085253608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2088967551
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
> @@ -0,0 +1,59 @@
> [...]
> +  configfile =
> +    (linuxConfig {
> +      inherit (linuxHeaders) src;
> +      makeTarget = "allnoconfig";
> +    }).overrideAttrs
> +      (oldAttrs: {
> +        buildPhase =
> +          oldAttrs.buildPhase

It's very unfortunate, and I have tried each and every other option to make this work, but `linuxConfig` doesn't have a convenient way to pass patches to the kernel config like `buildLinux` and friends have.
