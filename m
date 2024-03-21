From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.maestral: fix build
Date: Thu, 21 Mar 2024 11:28:49 +0000
Message-ID: <297682.rc1533710576@nixpkgs.nixlore.dev>
In-Reply-To: <297682.rc1533603512@nixpkgs.nixlore.dev>
References: <297682@nixpkgs.nixlore.dev> <297682.rc1533603512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297682#discussion_r1533710576
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -65,6 +66,14 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # Allow the use of survey >= 5 ; remove after new maestral release
> +    (fetchpatch {
> +      url = "https://github.com/samschott/maestral/commit/2c50d2ddb49a845ea97bd6b0f68c45d723fb304c.patch";
> +      hash = "sha256-1YvnnTAJPfj3Zt8K/J4GMhLsE2KhJsxP/j4DblF4LwI=";
> +    })
> +  ];

Sure, whatever gets this fixed on master the fastest.
