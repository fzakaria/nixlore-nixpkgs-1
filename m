From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflare-warp: init module
Date: Sun, 30 Jun 2024 13:28:52 +0000
Message-ID: <321142.rc1660181468@nixpkgs.nixlore.dev>
In-Reply-To: <321142.patch.7b32ea9abbe7@nixpkgs.nixlore.dev>
References: <321142@nixpkgs.nixlore.dev> <321142.patch.7b32ea9abbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321142#discussion_r1660181468
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
> @@ -0,0 +1,96 @@
> [...]
> +  options.services.cloudflare-warp = {
> +    enable = mkEnableOption "Cloudflare Zero Trust client daemon";
> +
> +    package = mkPackageOption pkgs "cloudflare-warp" { };
> +
> +    rootDir = mkOption {
> +      type = types.str;
> +      default = "/var/cloudflare-warp";

I think `/var/lib/cloudflare-warp` would be more conventional.
