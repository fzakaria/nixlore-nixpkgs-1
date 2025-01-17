From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Fri, 17 Jan 2025 20:08:40 +0000
Message-ID: <374457.rc1920688490@nixpkgs.nixlore.dev>
In-Reply-To: <374457.rc1920190467@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.rc1920190467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1920688490
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1601,48 +1601,32 @@ self: super: {
> [...]
> -        revision = null;
> -      }))
> -    ];
> +  inherit (
> +    let
> +      useUpstream = subdir: assert super.reflex-dom-core.version == "0.8.1.0" && super.reflex-dom.version == "0.6.3.1" ;
> +        overrideSrc rec {
> +          version = "0.8.1.1";

Ah right. So the issue here is that the repo has 2 packages so there's tags for each. I grabbed the latest but this is all on hackage now so we'll be able to drop it all soon.
Incidentally, changing from one of the tags to the other is how I got the stale hash above.
