From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: init at 1.4.0
Date: Sun, 17 Dec 2023 16:09:34 +0000
Message-ID: <273219.rc1429200706@nixpkgs.nixlore.dev>
In-Reply-To: <273219.rc1429197102@nixpkgs.nixlore.dev>
References: <273219@nixpkgs.nixlore.dev> <273219.rc1429197102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273219#discussion_r1429200706
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tuxclocker.nix b/nixos/modules/services/misc/tuxclocker.nix
> @@ -0,0 +1,71 @@
> [...]
> +            EndSection
> +          '');
> +        in
> +          concatStrings (map configSection cfg.enabledNVIDIADevices);
> +
> +        # https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/gpu/drm/amd/include/amd_shared.h#n207
> +        # Enable everything modifiable in TuxClocker
> +        boot.kernelParams = mkIf cfg.enableAMD [ "0xfffd7fff" ];

Indeed, good catch
