From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeromq: fix static, pkgConfigModules, move to by-name
Date: Sat, 19 Oct 2024 11:15:37 +0000
Message-ID: <349742.rc1807293422@nixpkgs.nixlore.dev>
In-Reply-To: <349742.patch.af3a9bcd2c1a@nixpkgs.nixlore.dev>
References: <349742@nixpkgs.nixlore.dev> <349742.patch.af3a9bcd2c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349742#discussion_r1807293422
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -126,9 +126,6 @@ self: super: builtins.intersectAttrs super {
>    # fix errors caused by hardening flags
>    epanet-haskell = disableHardening ["format"] super.epanet-haskell;
>  
> -  # Link the proper version.
> -  zeromq4-haskell = super.zeromq4-haskell.override { zeromq = pkgs.zeromq4; };
> -

I believe this entry is not needed any more, but I don't understand the haskell scaffolding well.
