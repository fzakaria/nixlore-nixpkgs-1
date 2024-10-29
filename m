From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitsas: 4.0.5 -> 5.7
Date: Tue, 29 Oct 2024 02:33:03 +0000
Message-ID: <347308.rc1819994649@nixpkgs.nixlore.dev>
In-Reply-To: <347308.patch.74b36317c02d@nixpkgs.nixlore.dev>
References: <347308@nixpkgs.nixlore.dev> <347308.patch.74b36317c02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347308#discussion_r1819994649
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30492,7 +30492,7 @@ with pkgs;
>  
>    kile = callPackage ../applications/editors/kile { };
>  
> -  kitsas = libsForQt5.callPackage ../applications/office/kitsas { };
> +  kitsas = qt6Packages.callPackage ../applications/office/kitsas { };

I'm not knowledgeable here but I think the preferred pattern these days is to use regular `callPackage` and just depend on `qt6`. You then take the relevant deps out of that package set.

That'd also allow moving this package to by-name.
