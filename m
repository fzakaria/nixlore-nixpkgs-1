From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Mon, 11 Nov 2024 17:41:04 +0000
Message-ID: <355111.rc1837009944@nixpkgs.nixlore.dev>
In-Reply-To: <355111@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1837009944
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amazon-ec2-net-utils.nix b/nixos/modules/services/networking/amazon-ec2-net-utils.nix
> @@ -0,0 +1,68 @@
> [...]
> +in
> +{
> +  options.services.amazon-ec2-net-utils = {
> +    enable = lib.mkEnableOption "amazon-ec2-net-utils";
> +    package = lib.mkPackageOption pkgs "amazon-ec2-net-utils" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

Should add a conditional to only enable if `systemd.network.enable` is `true`.
