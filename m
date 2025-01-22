From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 22 Jan 2025 10:25:52 +0000
Message-ID: <374753.rc1925074332@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc1922872477@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc1922872477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1925074332
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +in
> +(
> +
> +  stdenv.mkDerivation rec {
> +    name = "grub2-xen-images";
> +
> +    configs = ./configs;

I'm not sure if GRUB configurations should be considered "sources" since they're not source code in the traditional sense. As for `env`, it gives me an error because it only allows derivation, string, boolean or integer attributes, so let me know if going with this is proper.

```nix
env = {
  GRUB_CONFIGS = "${./configs}";
};
```

Or, if we decide to give the `configs` as string as env, should we also put that `${efiSystemsBuild.${stdenv.hostPlatform.system}.target}-${grubVariant}` in env as `GRUB_FORMAT` or such?
