From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Wed, 26 Jun 2024 18:40:37 +0000
Message-ID: <316901.rc1655361631@nixpkgs.nixlore.dev>
In-Reply-To: <316901.patch.81521b9e3896@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.patch.81521b9e3896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1655361631
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15402,6 +15404,20 @@ self: super: with self; {
>  
>    tree-sitter = callPackage ../development/python-modules/tree-sitter { };
>  
> +  tree-sitter0_21 = callPackage ../development/python-modules/tree-sitter0_21 { };

I know this is a bit late, but why are you copying and pasting the file instead of using overrideAttrs and just modifying the original package, that would make this a lot more maintainable and would ensure that the two versions nix expressions don't diverge from each other?
