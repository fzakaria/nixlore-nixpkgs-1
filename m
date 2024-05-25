From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Sat, 25 May 2024 22:34:27 +0000
Message-ID: <311156.rc1614915864@nixpkgs.nixlore.dev>
In-Reply-To: <311156.rc1600072171@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.rc1600072171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1614915864
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
> @@ -11,8 +11,8 @@ buildPythonPackage rec {
>    version = lib.getVersion capstone;
>    format = "setuptools";
>  
> -  # distutils usage
> -  disabled = pythonAtLeast "3.12";
> +  # Remove distutils usage when > 3.12 as 3.12 removes distutils.
> +  patches = if (pythonAtLeast "3.12") then [ ./remove-distutils.patch ] else [];

Removed the condition, and submitted upstream as https://github.com/capstone-engine/capstone/pull/2369
