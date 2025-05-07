From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 07 May 2025 12:22:25 +0000
Message-ID: <404864.rc2077502851@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.3fa95e4e9af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2077502851
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/vmlinux-btf.nix b/pkgs/os-specific/linux/systemd/vmlinux-btf.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # that systemd uses.
> +  configfile =
> +    (linuxConfig {
> +      inherit (linuxHeaders) src;
> +      makeTarget = "allnoconfig";
> +    }).overrideAttrs
> +      (oldAttrs: {
> +        depsBuildBuild = oldAttrs.depsBuildBuild ++ [ pahole ];

Can we just add this to `linuxConfig`? It just seems like a footgun for custom config users otherwise. I wonder what other tools we're missing there...
