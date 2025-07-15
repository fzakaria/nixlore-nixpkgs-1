From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 15 Jul 2025 21:27:59 +0000
Message-ID: <420575.rc2208731762@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205838014@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205838014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2208731762
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -714,6 +716,15 @@ let
>        cmakeFlags ? [ ],
>        mesonFlags ? [ ],
>  
> +      preserveMetaFields ? [

My primary intention was to allow disabling `nixMetaJSON` completely for derivations lacking a useful name and `meta` like `runCommand`, `linkFarm`, etc.
Additionally, there may be language ecosystems that wish to include more metadata.

I'll just switch to a static list; we can always make it configurable latter if needed.
