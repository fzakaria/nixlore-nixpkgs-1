From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleanup overrides after linked pulls made it to hackage
Date: Sun, 17 Nov 2024 07:28:03 +0000
Message-ID: <356650.rc1845316937@nixpkgs.nixlore.dev>
In-Reply-To: <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
References: <356650@nixpkgs.nixlore.dev> <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356650#discussion_r1845316937
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -19,8 +19,8 @@ in
>  with haskellLib;
>  
>  self: super: {
> -  # enable list-transformer, jailbreaking is necessary until next release >0.13.0: https://github.com/ivanperez-keera/dunai/issues/427

This was released, which made the flag conditionally increase the `transformers` upper-bound, so only the jailbreak can be removed. 
Very unusual situation, so I'm tempted to keep linking to the upstream issue even though it's closed.
