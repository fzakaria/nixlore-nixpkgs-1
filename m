From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: Add test attribute to please discoverTests
Date: Mon, 07 Jul 2025 19:56:41 +0000
Message-ID: <423272.rc2190914706@nixpkgs.nixlore.dev>
In-Reply-To: <423272.patch.0e326612020a@nixpkgs.nixlore.dev>
References: <423272@nixpkgs.nixlore.dev> <423272.patch.0e326612020a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423272#discussion_r2190914706
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -106,6 +106,11 @@ in
>      # useful for inspection (debugging / exploration)
>      passthru.config = config;
>  
> +    /**
> +      For discoverTests only. Deprecated. Will be removed when discoverTests can be removed from NixOS all-tests.nix.
> +    */
> +    passthru.test = config.test;

We might want to add a reverse link, aka a comment to `discoverTests`: "When removing this, also remove `passthru.test` in `...`. I have a feeling we might forget, otherwise.
