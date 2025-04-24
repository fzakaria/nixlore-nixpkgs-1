From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunspell: refactor, to by-name and add withDicts helper
Date: Thu, 24 Apr 2025 15:43:33 +0000
Message-ID: <397817.rc2058752916@nixpkgs.nixlore.dev>
In-Reply-To: <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
References: <397817@nixpkgs.nixlore.dev> <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397817#discussion_r2058752916
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9801,13 +9801,13 @@ with pkgs;
> [...]
> +   );
>  
> -  hunspellDictsChromium = recurseIntoAttrs (
> -    callPackages ../development/libraries/hunspell/dictionaries-chromium.nix { }
> -  );
> +   hunspellDictsChromium = recurseIntoAttrs (
> +     callPackages ../development/libraries/hunspell/dictionaries-chromium.nix { }
> +   );

This looks like an erroneous change here. The path is not updated, but the indentation is accidentally changed.
