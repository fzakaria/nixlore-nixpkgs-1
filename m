From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleanup overrides after linked pulls made it to hackage
Date: Sun, 17 Nov 2024 07:35:24 +0000
Message-ID: <356650.rc1845319131@nixpkgs.nixlore.dev>
In-Reply-To: <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
References: <356650@nixpkgs.nixlore.dev> <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356650#discussion_r1845319131
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2527,7 +2488,6 @@ self: super: {
>    system-fileio = doJailbreak (dontCheck super.system-fileio);
>  
>    # Bounds too strict on base and ghc-prim: https://github.com/tibbe/ekg-core/pull/43 (merged); waiting on hackage release
> -  ekg-core = assert super.ekg-core.version == "0.1.1.7"; doJailbreak super.ekg-core;
>    hasura-ekg-core = doJailbreak super.hasura-ekg-core;

`ekg-core` sits at 0.1.1.8 so this assert was failing, but `hasura-ekg-core` is a `non-hackage-packages` entry for the same lib at 0.1.1.7.
Not sure why it exists. Maybe it can be removed now?
