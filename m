From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Add toplevel jobs for all ghc versions
Date: Sat, 11 Nov 2023 01:12:53 +0000
Message-ID: <266682.rc1390079751@nixpkgs.nixlore.dev>
In-Reply-To: <266682.patch.46175bc01df4@nixpkgs.nixlore.dev>
References: <266682@nixpkgs.nixlore.dev> <266682.patch.46175bc01df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266682#discussion_r1390079751
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9108,6 +9108,10 @@ with pkgs;
>    hash-slinger = callPackage ../tools/security/hash-slinger { };
>  
>    haskell-language-server = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { };
> +  haskell-language-server-ghc-9_0 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "90" ]; };
> +  haskell-language-server-ghc-9_2 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "92" ]; };
> +  haskell-language-server-ghc-9_4 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "94" ]; };
> +  haskell-language-server-ghc-9_6 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "96" ]; };

Not that I have a strong opinion either way, but in the Haskell package sets use a format like `ghc94` instead of `ghc-9_4`.  It might make more sense to keep the same format for HLS as well, so use an attribute name like `haskell-language-server-ghc94`?

On the flip side, it feels like most packages in `all-packages.nix` use a format similar to `ghc-9_4` for version-specific attributes, so maybe a format like `haskell-language-server-ghc-9_4` is better?
