From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 03:32:40 +0000
Message-ID: <271347.rc1411562453@nixpkgs.nixlore.dev>
In-Reply-To: <271347.patch.25096a982657@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev> <271347.patch.25096a982657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#discussion_r1411562453
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41685,7 +41685,7 @@ with pkgs;
>  
>    snowsql = callPackage ../applications/misc/snowsql { };
>  
> -  snowmachine = python3Packages.callPackage ../applications/misc/snowmachine { };
> +  snowmachine = python3Packages.callPackage ../by-name/sn/snowmachine/package.nix { };

snowmachine is an application and should be using `buildPythonApplication` instead of `buildPythonPackage`

also you can avoid entry in all-packages, by calling `python3Packages.buildPythonApplication` directly
