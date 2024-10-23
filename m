From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice.nix: improve performance with early cut-off
Date: Wed, 23 Oct 2024 03:57:44 +0000
Message-ID: <350295.rc1811789931@nixpkgs.nixlore.dev>
In-Reply-To: <350295.patch.ea7c2e29be65@nixpkgs.nixlore.dev>
References: <350295@nixpkgs.nixlore.dev> <350295.patch.ea7c2e29be65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350295#discussion_r1811789931
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -170,5 +170,5 @@ in
>  
>    # Haskell package sets need this because they reimplement their own
>    # `newScope`.
> -  __splicedPackages = splicedPackages // { recurseForDerivations = false; };
> +  __splicedPackages = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;

Todo try early cutoff with splicedPackagesWithXorg
