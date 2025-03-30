From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: Migrate to by-name
Date: Sun, 30 Mar 2025 19:44:21 +0000
Message-ID: <394663.rc2020237580@nixpkgs.nixlore.dev>
In-Reply-To: <394663.patch.995536e6ce43@nixpkgs.nixlore.dev>
References: <394663@nixpkgs.nixlore.dev> <394663.patch.995536e6ce43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394663#discussion_r2020237580
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9765,9 +9765,7 @@ with pkgs;
>  
>    one_gadget = callPackage ../development/tools/misc/one_gadget { };
>  
> -  oneDNN = callPackage ../development/libraries/oneDNN { };
> -
> -  oneDNN_2 = callPackage ../development/libraries/oneDNN/2.nix { };
> +  oneDNN_2 = callPackage ../by-name/on/oneDNN/2.nix { };

I think it's better to move `pkgs/by-name/on/oneDNN/2.nix` to `pkgs/by-name/on/oneDNN_2/package.nix` and drop this line?
