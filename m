From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enchant: AppleSpell & configurable spelling provider support
Date: Sun, 02 Jun 2024 16:09:40 +0000
Message-ID: <310613.rc1623507095@nixpkgs.nixlore.dev>
In-Reply-To: <310613.patch.7ee75d6aa9b0@nixpkgs.nixlore.dev>
References: <310613@nixpkgs.nixlore.dev> <310613.patch.7ee75d6aa9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310613#discussion_r1623507095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
> @@ -51,10 +66,11 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-hspell"
> -    "--with-hunspell"
> -    "--with-nuspell"
> +    (lib.withFeature withAspell "aspell")
> +    (lib.withFeature withHspell "hspell")
> +    (lib.withFeature withHunspell "hunspell")
> +    (lib.withFeature withNuspell "nuspell")
> +    (lib.withFeature withAppleSpell "applespell")

I was wondering why we also triggered rebuilds on linux and that's because of this now disabled feature but that's alright.
