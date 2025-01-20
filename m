From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Mon, 20 Jan 2025 22:00:59 +0000
Message-ID: <374753.rc1922873512@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1922873512
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +          }-${grubVariant}/" | grep 'mod''$' | grep -v '^all_video\.mod''$')
> +        mkdir -p "$out/lib/grub-${grubVariant}"
> +        cp "grub-${
> +          efiSystemsBuild.${stdenv.hostPlatform.system}.target
> +        }-${grubVariant}.bin" $out/lib/grub-${grubVariant}/
> +      '';
> +
> +    meta = with lib; {

```suggestion
    meta = {
```
