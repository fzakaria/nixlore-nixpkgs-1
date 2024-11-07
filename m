From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Thu, 07 Nov 2024 20:27:14 +0000
Message-ID: <350645.rc1833326301@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1833203463@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1833203463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1833326301
X-GitHub-Login: t4ccer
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

I'm not sure. This isn't converted to any structured format, whole config is just envvars. Manually defined options below are there because upstream docs doesn't make great job explaining what you actually need to set and these are required
