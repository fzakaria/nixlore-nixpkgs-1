From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Fri, 17 Jan 2025 20:08:45 +0000
Message-ID: <374457.rc1920688572@nixpkgs.nixlore.dev>
In-Reply-To: <374457.rc1920189957@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.rc1920189957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1920688572
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1601,48 +1601,32 @@ self: super: {
> [...]
> -      (overrideCabal (drv: {
> -        editedCabalFile = null;
> -        revision = null;
> -      }))
> -    ];
> +  inherit (
> +    let
> +      useUpstream = subdir: assert super.reflex-dom-core.version == "0.8.1.0" && super.reflex-dom.version == "0.6.3.1" ;

Done
