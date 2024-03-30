From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: fix build on darwin
Date: Sat, 30 Mar 2024 19:23:06 +0000
Message-ID: <293576.rc1545482480@nixpkgs.nixlore.dev>
In-Reply-To: <293576.patch.9e7e5156e4fd@nixpkgs.nixlore.dev>
References: <293576@nixpkgs.nixlore.dev> <293576.patch.9e7e5156e4fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293576#discussion_r1545482480
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20053,7 +20053,9 @@ with pkgs;
>  
>    vtable-dumper = callPackage ../development/tools/misc/vtable-dumper { };
>  
> -  wails = callPackage ../development/tools/wails { };
> +  wails = callPackage ../development/tools/wails {
> +    stdenv = gccStdenv;
> +  };

Is this really necessary on darwin?
