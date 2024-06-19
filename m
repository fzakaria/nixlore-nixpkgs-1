From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Wed, 19 Jun 2024 05:56:19 +0000
Message-ID: <320475.rc1645446217@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1643198399@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1643198399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1645446217
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
> @@ -0,0 +1,54 @@
> [...]
> +  KMODDIR = "${builtins.placeholder "out"}/kernel";
> +
> +  meta = with lib; {
> +    description = "GPU firmware for FreeBSD drm-kmod";
> +    platforms = lib.platforms.freebsd;
> +    license =
> +      lib.optional withAmd licenses.unfreeRedistributableFirmware
> +      # Intel license requires no modification, this will wrap firmware files in an ELF

I took a look at the actual license file and it seems that it's the latter. I updated the verbage to be more explicit.
