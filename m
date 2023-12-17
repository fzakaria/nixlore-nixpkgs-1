From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: init at 1.4.0
Date: Sun, 17 Dec 2023 15:54:12 +0000
Message-ID: <273219.rc1429197102@nixpkgs.nixlore.dev>
In-Reply-To: <273219.patch.60cb6ee94f9a@nixpkgs.nixlore.dev>
References: <273219@nixpkgs.nixlore.dev> <273219.patch.60cb6ee94f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273219#discussion_r1429197102
X-GitHub-Login: delroth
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

Shouldn't this be amdgpu.ppfeaturemask=...?
