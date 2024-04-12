From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: disable gui by default and add limesuiteWithGui
Date: Fri, 12 Apr 2024 22:15:16 +0000
Message-ID: <303692.rc1563276581@nixpkgs.nixlore.dev>
In-Reply-To: <303692.rc1563270072@nixpkgs.nixlore.dev>
References: <303692@nixpkgs.nixlore.dev> <303692.rc1563270072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303692#discussion_r1563276581
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10490,9 +10490,17 @@ with pkgs;
>  
>    lidarr = callPackage ../servers/lidarr { };
>  
> -  limesuite = callPackage ../applications/radio/limesuite {
> -    inherit (darwin.apple_sdk.frameworks) GLUT;
> -  };
> +  inherit ({

If I don't do that the CI complains about the new package, because it's not in pkgs/by-name. This is the recommend way of dealing with this:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions
