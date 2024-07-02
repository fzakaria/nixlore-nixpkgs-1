From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers: remove myself
Date: Tue, 02 Jul 2024 18:58:46 +0000
Message-ID: <324101.rc1663021880@nixpkgs.nixlore.dev>
In-Reply-To: <324101.rc1663007592@nixpkgs.nixlore.dev>
References: <324101@nixpkgs.nixlore.dev> <324101.rc1663007592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324101#discussion_r1663021880
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -343,7 +343,7 @@ in {
>  
>      dddvb = callPackage ../os-specific/linux/dddvb { };
>  
> -    decklink = callPackage ../os-specific/linux/decklink { };
> +    decklink = throw "The decklink kernel module has been removed due to being unmaintained"; # Module removed on 2024-07-02

As already stated in the commit message: the package is quite difficult to maintain, complex, and breaks with basically every major kernel update or software update by BMD. The last time i (temporarily) stepped back from nixpkgs the package turned unusable within a few months.
