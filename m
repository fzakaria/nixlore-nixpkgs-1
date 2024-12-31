From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: move package to by-name directory
Date: Tue, 31 Dec 2024 06:54:42 +0000
Message-ID: <369466.rc1899948043@nixpkgs.nixlore.dev>
In-Reply-To: <369466.rc1899883300@nixpkgs.nixlore.dev>
References: <369466@nixpkgs.nixlore.dev> <369466.rc1899883300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369466#discussion_r1899948043
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4951,7 +4951,7 @@ with pkgs;
>  
>    qosmic = libsForQt5.callPackage ../applications/graphics/qosmic { };
>  
> -  qownnotes = qt6Packages.callPackage ../applications/office/qownnotes {
> +  qownnotes = callPackage ../by-name/qo/qownnotes/package.nix {

I thought those declarations should still be done there **if needed** (see https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults). I saw many by-name packages in `pkgs/top-level/all-packages.nix`. 🤔
