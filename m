From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 08:00:03 +0000
Message-ID: <408387.rc2099627811@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2099627811
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -368,5 +405,56 @@ in
> [...]
> +          ${lib.getExe pkgs.sbctl} sign /run/fwupd-efi/fwupd*.efi
> +        '';
> +      };
> +
> +      services.fwupd.uefiCapsuleSettings = {
> +        DisableShimForSecureBoot = true;
> +      };
> +    })

Add a comment on top of the lib.mkIf. As in why this is needed.

Something along the lines of "Fwupd binary needs to be signed in secure boot mode"
