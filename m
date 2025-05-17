From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sat, 17 May 2025 10:30:20 +0000
Message-ID: <404864.rc2094087225@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2094087225
X-GitHub-Login: alyssais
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

I don't think we should be using overrideAttrs like this in Nixpkgs — we control the linuxConfig API, so we can add a proper parameter to it rather than doing a hacky override.
