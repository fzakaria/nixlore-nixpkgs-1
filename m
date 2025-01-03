From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: use real instead of sample in download help; warn about credentials in store
Date: Fri, 03 Jan 2025 18:35:34 +0000
Message-ID: <351555.rc1902060636@nixpkgs.nixlore.dev>
In-Reply-To: <351555.rc1827678715@nixpkgs.nixlore.dev>
References: <351555@nixpkgs.nixlore.dev> <351555.rc1827678715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351555#discussion_r1902060636
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
> @@ -40,45 +40,47 @@ let
> [...]
>  
> -      releaseType=alpha
> -      version=0.17.74
> -      nix-prefetch-url file://\''$HOME/Downloads/factorio_\''${releaseType}_x64_\''${version}.tar.xz --name factorio_\''${releaseType}_x64-\''${version}.tar.xz
> +        nix-prefetch-url file://\''$HOME/Downloads/${dlName} --name ${storeName}
>  
> -    Note the ultimate "_" is replaced with "-" in the --name arg!
> +      Note the ultimate "_" is replaced with "-" in the --name arg!

Removed it.
