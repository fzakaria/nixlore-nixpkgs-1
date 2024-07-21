From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Sun, 21 Jul 2024 04:13:47 +0000
Message-ID: <328785.rc1685633822@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1685633822
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1174,6 +1181,13 @@ self: super: {
> [...]
>    digestive-functors = doJailbreak super.digestive-functors;
>  
> +  # claims to not work on freebsd. works anyway
> +  digest = super.digest.overrideAttrs {
> +    postPatch = ''
> +      sed -E -i -e 's/ && !os\(freebsd\)//' digest.cabal
> +    '';
> +  };

Could you link to and/or file an upstream issue for this?
