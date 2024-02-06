From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Tue, 06 Feb 2024 14:33:32 +0000
Message-ID: <286518.rc1479932426@nixpkgs.nixlore.dev>
In-Reply-To: <286518.rc1479902326@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.rc1479902326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1479932426
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1070,30 +1070,29 @@ rec {
>      else concatMapStringsSep "." escapeNixIdentifier path;
>  
>  
> -  /* Get a package output.
> +  /* Get the output derivation with specific name of a package.

Ah, thats why the confusion..., so `foo.dummy` is a derivation, correct?. So whats the term for it?  So `dummy` can be described as the attribute set of the output `dummy` of package `foo` , aka the `output derivation`  :-). but if its not a thing, then lets call it what? `derivation output` (I am a non-native speaker), so really unsure if thats clearer. Maybe one should just document that `pkg.${name}` is returned if it exists which is a what?.

I am confused now what type `pkgs.${name}` really is, if its an attribute set, why does `nix repl` return `<<...>>` (e.g. a derivation).
