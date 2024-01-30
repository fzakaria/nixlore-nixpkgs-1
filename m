From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera-qcam: init
Date: Tue, 30 Jan 2024 21:18:26 +0000
Message-ID: <284964.rc1471974549@nixpkgs.nixlore.dev>
In-Reply-To: <284964.patch.d6ee968663f3@nixpkgs.nixlore.dev>
References: <284964@nixpkgs.nixlore.dev> <284964.patch.d6ee968663f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284964#discussion_r1471974549
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22463,7 +22463,7 @@ with pkgs;
>  
>    libcacard = callPackage ../development/libraries/libcacard { };
>  
> -  libcamera = callPackage ../development/libraries/libcamera { };
> +  libcamera-qcam = callPackage ../by-name/li/libcamera/package.nix { withQcam = true; };

Oh the `pkgs/by-name` check fails in a way I didn't really intend to. This specifically should be allowed according to RFC 140: https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#package-variants

Sorry for that, I'll need to fix this. You can ignore the CI failure!

Edit: Will be fixed with https://github.com/NixOS/nixpkgs/pull/285089
