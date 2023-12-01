From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Fri, 01 Dec 2023 18:46:20 +0000
Message-ID: <270250.rc1412460269@nixpkgs.nixlore.dev>
In-Reply-To: <270250.rc1410802644@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.rc1410802644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1412460269
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "resources";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

Please don't use this.

`name = "${finalAttrs.pname}...` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
