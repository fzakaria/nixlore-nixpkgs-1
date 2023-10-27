From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Fri, 27 Oct 2023 21:37:40 +0000
Message-ID: <263132.rc1375067188@nixpkgs.nixlore.dev>
In-Reply-To: <263132.rc1370175285@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.rc1370175285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1375067188
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
> @@ -0,0 +1,23 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.bitcraze;
> +
> +in
> +{

Not sure. This module pretty much only has to set up udev and the plugdev group, which is required if you want to use the hardware via e.g. the python library as well. I don't think the module needs to impose which software should be installed in addition.
