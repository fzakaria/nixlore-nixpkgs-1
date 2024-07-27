From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dm-tree: fix darwin build
Date: Sat, 27 Jul 2024 20:48:34 +0000
Message-ID: <329946.rc1694016054@nixpkgs.nixlore.dev>
In-Reply-To: <329946.rc1693491943@nixpkgs.nixlore.dev>
References: <329946@nixpkgs.nixlore.dev> <329946.rc1693491943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329946#discussion_r1694016054
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -24,7 +36,10 @@ buildPythonPackage rec {
>      hash = "sha256-VvSJTuEYjIz/4TTibSLkbg65YmcYqHImTHOomeorMJc=";
>    };
>  
> -  patches = [ ./cmake.patch ];
> +  patches = [
> +    patchCMakeAbseil
> +    patchCMakePybind
> +  ] ++ (lib.optional stdenv.isDarwin ./0003-don-t-configure-apple.patch);

It's my patch, figured it out locally. 

As for cmake patch I replaced the combined patch with two smaller ones that copy the logic from conda forge, it appeared to be a good source of inspiration for "how to debug this"
