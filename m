From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.argon2: fix build
Date: Mon, 24 Jun 2024 21:35:02 +0000
Message-ID: <322272.rc1651669199@nixpkgs.nixlore.dev>
In-Reply-To: <322272.patch.5f1eda14639d@nixpkgs.nixlore.dev>
References: <322272@nixpkgs.nixlore.dev> <322272.patch.5f1eda14639d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322272#discussion_r1651669199
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3140,4 +3140,10 @@ self: super: {
>      hash = "sha256-tFOWpjGmZANC7H82QapZ36raaNWuZ6F3BgjxnfTXpMs=";
>    }) super.proto3-wire;
>  
> +  argon2 = appendPatch (fetchpatch {
> +    # https://github.com/haskell-hvr/argon2/pull/20
> +    url = "https://github.com/haskell-hvr/argon2/commit/f7cc92f18e233e6b1dabf1798dd099e17b6a81a1.patch";
> +    hash = "sha256-JxraFWzErJT4EhELa3PWBGHaLT9OLgEPNSnxwpdpHd0=";
> +  }) (doJailbreak super.argon2); # Unmaintained

There's a PR up that bumps the bounds, but it conflicts with revisions.
Last commit on master is 5 years old, so we're stuck with 4+ revisions not under source control
