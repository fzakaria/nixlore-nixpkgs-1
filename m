From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Sun, 12 May 2024 12:09:52 +0000
Message-ID: <310809.rc1597624521@nixpkgs.nixlore.dev>
In-Reply-To: <310809.rc1597446391@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev> <310809.rc1597446391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#discussion_r1597624521
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19221,7 +19221,25 @@ with pkgs;
>  
>    norminette = callPackage ../development/tools/norminette { };
>  
> -  nwjs = callPackage ../development/tools/nwjs { };
> +  nwjs = callPackage ../development/tools/nwjs {
> +    version = "0.85.0";

regarding overrideAttrs, I don't see how it's possible to make it work without code duplication. We're interpolating the version in the url, so we'd have to do it again with a new value for version.
I made version and hashes the same kind of input as `sdk`. Also, python uses a similar approach to allow for multiple versions
