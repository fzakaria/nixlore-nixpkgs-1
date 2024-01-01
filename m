From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Mon, 01 Jan 2024 22:16:16 +0000
Message-ID: <275614.rc1439091594@nixpkgs.nixlore.dev>
In-Reply-To: <275614.rc1439038674@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev> <275614.rc1439038674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#discussion_r1439091594
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2797,4 +2803,7 @@ self: super: {
>      ghc-syntax-highlighter = self.ghc-syntax-highlighter_0_0_10_0;
>    });
>  
> +  # Too strict bounds on megaparsec
> +  configurator-pg = doJailbreak super.configurator-pg;

It was already reported and fixed upstream it seems; I added the version and PR as a comment - I assume the jailbreak can be removed with the next Hackage update.
