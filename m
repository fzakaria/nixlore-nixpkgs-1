From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Mon, 08 Sep 2025 14:01:23 +0000
Message-ID: <418826.rc2330350068@nixpkgs.nixlore.dev>
In-Reply-To: <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.patch.b5fff63550c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2330350068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/udp-over-tcp.nix b/nixos/modules/services/networking/udp-over-tcp.nix
> @@ -0,0 +1,204 @@
> [...]
> +{
> +  options.services.udp-over-tcp = {
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.udp-over-tcp;
> +      defaultText = lib.literalExpression "pkgs.udp-over-tcp";
> +      description = "udp-over-tcp package to use";
> +    };

Please use lib.mkPackageOption helper
