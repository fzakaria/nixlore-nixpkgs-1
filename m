From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Fri, 19 Apr 2024 07:21:45 +0000
Message-ID: <302136.rc1571943141@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1571933499@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1571933499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1571943141
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +phpPackage.buildComposerProject (finalAttrs: {
> +  inherit pname src version;
> +
> +  vendorHash = "sha256-CVGKyyLp5hjjpEulDNEYfljU4OgPBaFcYQQAUf6GeGs=";
> +
> +  passthru = {
> +    inherit phpPackage;

So that the exact same package can be used by php-fpm in the module. That way, in case firefly-iii requires a different set of extensions in a future iteration we can rest easy knowing this variable references that same php package.
