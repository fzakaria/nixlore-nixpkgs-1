From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Mon, 05 Feb 2024 22:45:18 +0000
Message-ID: <286368.rc1479018278@nixpkgs.nixlore.dev>
In-Reply-To: <286368.r1863973102@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.r1863973102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1479018278
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39654,6 +39654,10 @@ with pkgs;
>  
>    gedit = callPackage ../applications/editors/gedit { };
>  
> +  gerbolyze = callPackage ../by-name/ge/gerbolyze/package.nix {
> +    pythonPackages = python3Packages;

Perhaps in gerbolyze's package.nix you could pass `pythonPackages` as a function argument that defaults to `python3Packages`? That would let you remove this entry.
