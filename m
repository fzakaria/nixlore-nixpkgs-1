From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Fri, 17 Jan 2025 13:25:57 +0000
Message-ID: <374457.rc1920189957@nixpkgs.nixlore.dev>
In-Reply-To: <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1920189957
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1601,48 +1601,32 @@ self: super: {
> [...]
> -      (overrideCabal (drv: {
> -        editedCabalFile = null;
> -        revision = null;
> -      }))
> -    ];
> +  inherit (
> +    let
> +      useUpstream = subdir: assert super.reflex-dom-core.version == "0.8.1.0" && super.reflex-dom.version == "0.6.3.1" ;

I have a preference for using `lib.warnIf` and friends for this sort of thing since the asserts can make downstream overrides impossible. That being said, not a requirement currently, we have a lot of these currently and should do a “treewide” change porting them over at some point.
