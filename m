From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Tue, 16 Apr 2024 15:03:31 +0000
Message-ID: <302300.rc1567522527@nixpkgs.nixlore.dev>
In-Reply-To: <302300.patch.b6ef9ffdfd54@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.patch.b6ef9ffdfd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1567522527
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -167,10 +167,17 @@ let
> [...]
> +      compress =
> +        if ! (firmware.compressFirmware or true) then
> +          id
> +        else
> +          if kernelAtLeast "5.19" then pkgs.compressFirmwareZstd
> +          else if kernelAtLeast "5.3" then pkgs.compressFirmwareXz
> +          else id;
> +    in compress firmware;

nit: no need to wrap this all in an extra lambda
```suggestion
  compressFirmware = let
      inherit (config.boot.kernelPackages) kernelAtLeast;
    in
      if ! (firmware.compressFirmware or true) then
        id
      else
        if kernelAtLeast "5.19" then pkgs.compressFirmwareZstd
        else if kernelAtLeast "5.3" then pkgs.compressFirmwareXz
        else id;
```
