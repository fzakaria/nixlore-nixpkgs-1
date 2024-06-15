From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sat, 15 Jun 2024 08:04:41 +0000
Message-ID: <319865.rc1640879365@nixpkgs.nixlore.dev>
In-Reply-To: <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1640879365
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,40 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.amdgpu;
> +in {
> +  options.hardware.amdgpu = {
> +    legacySupport.enable = lib.mkEnableOption ''support for old AMD graphics cards, this uses
> +      `amdgpu` instead of `radeonsi` driver Southern Islands (SI) and Sea Islands (CIK) cards

Wording nit: missing "for" between "driver" and "Southern Islands". Also, this should probably have some rough idea of what the affected hardware actually is (HD 7000/8000 series), and warn the users that analog video outputs will not work (which is why it's not enabled by default in the first place).
