From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 14:35:27 +0000
Message-ID: <319865.rc1641884530@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1641884499@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1641884499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641884530
X-GitHub-Login: K900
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

Also, it should really say "kernel module", not "driver".
