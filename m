From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Thu, 12 Dec 2024 00:25:42 +0000
Message-ID: <364360.rc1881195022@nixpkgs.nixlore.dev>
In-Reply-To: <364360.rc1881159466@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.rc1881159466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881195022
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3755,6 +3755,10 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  hellwal = callPackage ./../by-name/he/hellwal/package.nix {
> +    stdenv = gccStdenv;

The error really could be improved, sorry for the confusion! :sweat_smile: 

I'll reword: `all-packages.nix` does not need to be changed at all in this PR, the directory `pkgs/by-name/he/hellwal` existing makes the attribute `pkgs.hellwal` exist too. So you can remove this entry here entirely :)
