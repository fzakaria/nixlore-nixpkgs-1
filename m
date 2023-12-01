From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Fri, 01 Dec 2023 18:56:57 +0000
Message-ID: <270250.rc1412469542@nixpkgs.nixlore.dev>
In-Reply-To: <270250.rc1410802644@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.rc1410802644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1412469542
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

For the same reasons explained in the link I posted. Basically, changing the `pname` shouldn't alter the subsequent `srcs` in `fetchCargoTarball`, there's no need to.
