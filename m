From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add x32 subarchitecture for x86_64-linux
Date: Sun, 21 Jul 2024 05:34:35 +0000
Message-ID: <328767.rc1685646560@nixpkgs.nixlore.dev>
In-Reply-To: <328767.patch.b62a08e3c1ce@nixpkgs.nixlore.dev>
References: <328767@nixpkgs.nixlore.dev> <328767.patch.b62a08e3c1ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328767#discussion_r1685646560
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
> @@ -98,6 +98,17 @@ with lib;
> [...]
>        '';
>      };
> +
> +    security.enableX32Abi = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable the x32 subarchitecture on x86_64 kernels.

do you plan to add a gnux32 target support to build packages in nixpkgs? Otherwise it might not be very useful. I can have a look at adding it as well.
