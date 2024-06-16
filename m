From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 21:14:02 +0000
Message-ID: <319865.rc1641981279@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1641884499@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1641884499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641981279
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,45 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.amdgpu;
> +in {
> +  options.hardware.amdgpu = {
> +    legacySupport.enable = lib.mkEnableOption ''
> +      support for old AMD graphics cards, this uses `amdgpu`

Please note the difference between `radeon` and `radeonsi`. One is a kernel driver for old Radeon cards and the other a modern OpenGL driver for all sorts of Radeon cards, including ones powered by AMDGPU.
