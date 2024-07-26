From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dm-tree: fix darwin build
Date: Fri, 26 Jul 2024 19:17:34 +0000
Message-ID: <329946.rc1693491943@nixpkgs.nixlore.dev>
In-Reply-To: <329946.patch.b56adcaac715@nixpkgs.nixlore.dev>
References: <329946@nixpkgs.nixlore.dev> <329946.patch.b56adcaac715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329946#discussion_r1693491943
X-GitHub-Login: samuela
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

why get rid of `cmake.patch`? also why can't we download `0003-don-t-configure-apple.patch`?
