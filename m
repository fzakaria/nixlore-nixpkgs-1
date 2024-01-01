From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Mon, 01 Jan 2024 14:35:04 +0000
Message-ID: <275614.rc1439038674@nixpkgs.nixlore.dev>
In-Reply-To: <275614.patch.111c8d73a479@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev> <275614.patch.111c8d73a479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#discussion_r1439038674
X-GitHub-Login: maralorn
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

Can you maybe open an upstream issue making them aware of this and link it in a comment.
It would also be nice to have version numbers and a date in the comments so that we can tell when to remove this override.
