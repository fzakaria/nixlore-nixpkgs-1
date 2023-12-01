From: "Lukas-Heiligenbrunner" <Lukas-Heiligenbrunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Fri, 01 Dec 2023 18:45:23 +0000
Message-ID: <270250.rc1412459522@nixpkgs.nixlore.dev>
In-Reply-To: <270250.rc1410802644@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.rc1410802644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1412459522
X-GitHub-Login: Lukas-Heiligenbrunner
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

I've changed this one too. 
Why is this also necessary here?
