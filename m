From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Mon, 07 Apr 2025 10:40:34 +0000
Message-ID: <346940.rc2030968983@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2030968983
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
> @@ -0,0 +1,125 @@
> [...]
> +        default = if pkgs.hostPlatform.isAarch64 then "uefi" else "uefi-preferred";
> +      };
> +    };
> +
> +  };
> +
> +  config = {
> +    boot.loader.grub = {

Do we wanna default to `systemd-boot` for pure EFI images?
