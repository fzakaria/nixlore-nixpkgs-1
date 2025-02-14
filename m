From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Fri, 14 Feb 2025 17:56:41 +0000
Message-ID: <381864.rc1956530575@nixpkgs.nixlore.dev>
In-Reply-To: <381864.rc1955376287@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev> <381864.rc1955376287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#discussion_r1956530575
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -319,7 +315,7 @@ self: super: {
>    superbuffer = doJailbreak super.superbuffer;
>  
>    # Needs older QuickCheck version
> -  attoparsec-varword = dontCheck super.attoparsec-varword;
> +  attoparsec-varword = doJailbreak (dontCheck super.attoparsec-varword);

Yes, on attoparsec. The change landed in the wrong commit, and I forgot to add a comment about it. Fixed.
