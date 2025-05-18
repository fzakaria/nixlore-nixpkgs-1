From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 18 May 2025 17:36:51 +0000
Message-ID: <404864.rc2094585502@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094087225@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094087225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2094585502
X-GitHub-Login: dramforever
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

iiuc alyssa's idea was not to go back to plain `stdenv.mkDerivation`, but to add this as an argument to `linuxConfig`
