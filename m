From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 14:17:19 +0000
Message-ID: <330917.rc1701912267@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1701845713@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1701845713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701912267
X-GitHub-Login: PedroHLC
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

`platforms = [ "x86_64-linux" ];` should do it. It will then show:

![image](https://github.com/user-attachments/assets/4b32eafe-2cb1-43da-a455-45e9ec1a1576)
