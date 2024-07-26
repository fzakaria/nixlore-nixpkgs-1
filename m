From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/haskus-utils-variant: do not run tests
Date: Fri, 26 Jul 2024 09:53:48 +0000
Message-ID: <330128.rc1692807237@nixpkgs.nixlore.dev>
In-Reply-To: <330128.patch.09571d416842@nixpkgs.nixlore.dev>
References: <330128@nixpkgs.nixlore.dev> <330128.patch.09571d416842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330128#discussion_r1692807237
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -125,6 +125,9 @@ self: super: {
>    ### END HASKELL-LANGUAGE-SERVER SECTION ###
>    ###########################################
>  
> +  # needed for ghcup
> +  haskus-utils-variant = dontCheck super.haskus-utils-variant;

Could you leave a comment about why this needs to be `dontCheck`?  Are the tests incorrect and need to be fixed upstream (in which case, can you report this upstream)?  Or are the tests trying to do something weird that doesn't work in the nix sandbox?
