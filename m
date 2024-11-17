From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleanup overrides after linked pulls made it to hackage
Date: Sun, 17 Nov 2024 07:33:20 +0000
Message-ID: <356650.rc1845318496@nixpkgs.nixlore.dev>
In-Reply-To: <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
References: <356650@nixpkgs.nixlore.dev> <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356650#discussion_r1845318496
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1233,9 +1224,6 @@ self: super: {
>    # dontCheck can be removed on the next package set bump
>    vulkan-utils = dontCheck (addExtraLibrary pkgs.vulkan-headers super.vulkan-utils);
>  
> -  # https://github.com/dmwit/encoding/pull/3
> -  encoding = doJailbreak (appendPatch ./patches/encoding-Cabal-2.0.patch super.encoding);

This one is *slow* to build, sat for a few minutes during "processing library" stage for no apparent reason.
