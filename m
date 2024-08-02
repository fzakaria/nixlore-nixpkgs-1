From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:30:21 +0000
Message-ID: <330917.rc1701853441@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1701845713@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1701845713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701853441
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,312 @@
> [...]
> +
> +        structuredExtraConfig = config;
> +
> +        extraMeta = {
> +          branch = lib.versions.majorMinor version;
> +          maintainers = with lib.maintainers; [ drakon64 ];
> +          description = variantDescription;
> +          broken = stdenv.isAarch64;

Though, I think this could work on `aarch64-linux`, it's just that this has not been tested.
