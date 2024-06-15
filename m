From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sat, 15 Jun 2024 19:10:15 +0000
Message-ID: <319865.rc1641409787@nixpkgs.nixlore.dev>
In-Reply-To: <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641409787
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,42 @@
> [...]
> +let
> +  cfg = config.hardware.amdgpu;
> +in {
> +  options.hardware.amdgpu = {
> +    legacySupport.enable = lib.mkEnableOption ''support for old AMD graphics cards,
> +      this uses `amdgpu` instead of `radeonsi` driver for Southern Islands (Radeon HD 7000)
> +      series and Sea Islands (Radeon HD 7000) series cards.
> +      Note: this does NOT add support for analog video output graphics cards.

It does not _not add_ support, it _removes_ support. Analog output works on GPUs that have it with radeonsi, but not with amdgpu.
