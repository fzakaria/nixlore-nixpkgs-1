From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 01:53:17 +0000
Message-ID: <337261.rc1732017167@nixpkgs.nixlore.dev>
In-Reply-To: <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1732017167
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,74 @@
> [...]
>    };
>  
> +  buildInputs = [ squashfsTools curl python3];
> +
> +  unpackPhase = if stdenv.isAarch64 then ''
> +    curl -# -o lacros.squashfs "file://$src"
> +    unsquashfs -q lacros.squashfs 'WidevineCdm/*'
> +    python3 ${widevine-installer}/bin/widevine_fixup.py squashfs-root/WidevineCdm/_platform_specific/cros_arm64/libwidevinecdm.so libwidevinecdm.so

This could be `$widevineInstaller` once `widevine-installer` is `widevineInstaller`.
