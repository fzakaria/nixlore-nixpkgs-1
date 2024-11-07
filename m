From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Thu, 07 Nov 2024 18:56:49 +0000
Message-ID: <350645.rc1833203463@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1833203463
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,177 @@
> [...]
> +# All defaults are from https://github.com/bluesky-social/pds/blob/8b9fc24cec5f30066b0d0b86d2b0ba3d66c2b532/installer.sh
> +{
> +  options.services.pds = {
> +    enable = mkEnableOption "pds";
> +
> +    package = mkPackageOption pkgs "pds" { };
> +
> +    environment = mkOption {

Is there any reason to not use a freeform `settings` here? See [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) and also the [NixOS Manual](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules).
