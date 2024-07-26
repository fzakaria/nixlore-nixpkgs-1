From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Fri, 26 Jul 2024 14:51:07 +0000
Message-ID: <312381.rc1693212280@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.5431aacb8418@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.5431aacb8418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1693212280
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8949,8 +8949,6 @@ with pkgs;
>  
>    idle3tools = callPackage ../tools/system/idle3tools { };
>  
> -  ifcopenshell = with python3Packages; toPythonApplication ifcopenshell;

my understanding is that this is useful if python provides some cli tools. This is not the case here. 

There *are* some binaries in `$out/bin` though. I believe that to make things properly, these should be in another derivation in libraries/, with python build disabled. Or maybe this just uses the current default python3 version and in this case I should keep this line?
