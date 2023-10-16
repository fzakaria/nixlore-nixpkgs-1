From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: convert to buildComposerProject
Date: Mon, 16 Oct 2023 16:07:02 +0000
Message-ID: <261432.rc1360910527@nixpkgs.nixlore.dev>
In-Reply-To: <261432.patch.d91c530a552c@nixpkgs.nixlore.dev>
References: <261432@nixpkgs.nixlore.dev> <261432.patch.d91c530a552c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261432#discussion_r1360910527
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
> @@ -1,52 +1,52 @@
> [...]
> +    hash = "sha256-EU+teGxo7YZkD7kNXk9jRyARpzWz5OMRmaWqQ6eMKYY=";
>    };
>  
> -  passthru.tests = nixosTests.snipe-it;
> -  passthru.phpPackage = php;
> +  vendorHash = "sha256-JcBcrETbjGJFlG1dH/XXqmb9MlKr0ICdnEx7/61Z5io=";
> +
> +  installPhase = ''

How about using a `postInstall` hook? So you don't have to copy the files yourself.
