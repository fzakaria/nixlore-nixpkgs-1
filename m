From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Wed, 14 May 2025 19:28:15 +0000
Message-ID: <407034.rc2089598684@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2089176365@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2089176365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2089598684
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -0,0 +1,466 @@
> [...]
> +  pkg =
> +    hostName: cfg:
> +    pkgs.stdenv.mkDerivation rec {
> +      pname = "drupal-${hostName}";
> +      version = src.version;
> +      src = cfg.package;
> +
> +      installPhase = ''

I've added the necessary hooks to the instlallPhase attribute with my [latest commit](https://github.com/NixOS/nixpkgs/pull/407034/commits/63ac6cfc049ffb2d76b1a9b0dad48ff822dd3a1a). I think this ought to cover the bases for simple user overrides.
