From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunspell: refactor, to by-name and add withDicts helper
Date: Thu, 24 Apr 2025 15:51:58 +0000
Message-ID: <397817.rc2058767815@nixpkgs.nixlore.dev>
In-Reply-To: <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
References: <397817@nixpkgs.nixlore.dev> <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397817#discussion_r2058767815
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9801,15 +9801,17 @@ with pkgs;
> [...]
> +  hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
>  
> -   hunspellDictsChromium = recurseIntoAttrs (
> -     callPackages ../development/libraries/hunspell/dictionaries-chromium.nix { }
> -   );
> +  hunspellDictsChromium = recurseIntoAttrs (
> +    callPackages ../by-name/hu/hunspell/dictionaries-chromium.nix { }
> +  );

This change should go in the previous commit.
