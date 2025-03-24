From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Mon, 24 Mar 2025 19:44:55 +0000
Message-ID: <392832.rc2010825027@nixpkgs.nixlore.dev>
In-Reply-To: <392832.patch.ac543ea035a0@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev> <392832.patch.ac543ea035a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#discussion_r2010825027
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -106,131 +123,173 @@ let
> [...]
> +      nix_2_25 = common {
> +        version = "2.25.5";
> +        hash = "sha256-9xrQhrqHCSqWsQveykZvG/ZMu0se66fUQw3xVSg6BpQ=";
> +        self_attribute_name = "nix_2_25";
> +      };
> 
> -  nix_2_26 = addTests "nix_2_26" (callPackage ./vendor/2_26/componentized.nix { inherit (self.nix_2_24.meta) maintainers; });
> +      components.nix_2_26 = (

Exposing the components as a first-class scope is required for cross compilation.
