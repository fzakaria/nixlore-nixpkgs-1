From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic.haskellPackages: run checks by default
Date: Sun, 15 Sep 2024 16:03:22 +0000
Message-ID: <342094.rc1760102795@nixpkgs.nixlore.dev>
In-Reply-To: <342094.patch.7a63cb974632@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev> <342094.patch.7a63cb974632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094#discussion_r1760102795
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2273,6 +2273,13 @@ self: super: {
> [...]
>    utf8-light = doJailbreak super.utf8-light;
> 
> +  # Fails to build in pkgsStatic with:
> +  #  Preprocessing test suite 'hashable-tests' for hashable-1.4.4.0..
> +  #  Mmap.hsc: In function ‘_hsc2hs_test13’:
> +  #  Mmap.hsc:54:20: error: storage size of ‘test_array’ isn’t constant
> +  #  compilation failed
> +  hashable = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.hashable;

I don't know whether that's a problem with hashable, hsc2hs or nixpkgs. Any ideas?
