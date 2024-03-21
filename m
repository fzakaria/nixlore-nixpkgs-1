From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Thu, 21 Mar 2024 01:20:39 +0000
Message-ID: <294314.rc1533123081@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1530683854@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1530683854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1533123081
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4644,7 +4644,7 @@ with pkgs;
>  
>    clevercsv = with python3Packages; toPythonApplication clevercsv;
>  
> -  clevis = callPackage ../tools/security/clevis {
> +  clevis = callPackage ../by-name/cl/clevis/package.nix {
>      asciidoc = asciidoc-full;
>    };

As @infinisil recommended, changes on the `override` interface should not happen at will.
At least I should test if asciidoc works fine before trying to inline it.
