From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Tue, 07 May 2024 09:52:54 +0000
Message-ID: <309650.rc1592150178@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1591549852@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1591549852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1592150178
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  (self: super: {
> +    ghcjs-base = super.ghcjs-base_0_8_0_0;
> +  })
> +
> +  (self: super: {
> +    ghcjs-dom-javascript = unmarkBroken super.ghcjs-dom-javascript;
> +    ghcjs-dom-jsffi = unmarkBroken super.ghcjs-dom-jsffi;

This “just” needs a fix in distribution-nixpkgs. The relevant code there was written before GHC upstream/Cabal forced us to adopt the javascript arch prefix and I forgot to change it there, too.
