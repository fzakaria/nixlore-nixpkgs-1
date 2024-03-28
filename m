From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: wrap binary supplying runtime `nix` dependency in `PATH`
Date: Thu, 28 Mar 2024 21:07:06 +0000
Message-ID: <298492.rc1543711616@nixpkgs.nixlore.dev>
In-Reply-To: <298492.rc1542590004@nixpkgs.nixlore.dev>
References: <298492@nixpkgs.nixlore.dev> <298492.rc1542590004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298492#discussion_r1543711616
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -305,7 +305,13 @@ self: super: builtins.intersectAttrs super {
>    ghc-debug-brick  = enableSeparateBinOutput super.ghc-debug-brick;
>    nixfmt  = enableSeparateBinOutput super.nixfmt;
>    calligraphy = enableSeparateBinOutput super.calligraphy;
> -  niv = enableSeparateBinOutput (self.generateOptparseApplicativeCompletions [ "niv" ] super.niv);
> +  niv = overrideCabal (drv: {

Yeah this was my first encounter with the haskell packageset, and I found it .. unusual to say the least. So found it hard to determine what would be considered "neat".
